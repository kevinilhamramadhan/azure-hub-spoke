# Azure Hub-Spoke Network with Terraform

Terraform code for a multi-tier web application on Azure (static frontend, Python API, PostgreSQL) built on a hub-spoke network across two regions.

The environment was first built in the Azure portal and then **imported** into Terraform (brownfield), so Terraform became the single source of truth.

## Architecture

```
Internet ─► Public LB ─► vm-web01 (zone 1) / vm-web02 (zone 2)         [spoke-web VNet, East Asia]
                              │  /api/* (UDR → NVA)
                              ▼
                 vm-nva01 10.40.0.132 (IP forwarding)                   [hub VNet, East Asia]
                              │  global VNet peering
                              ▼
          Internal LB 10.40.2.10 ─► vm-api01 ─► vm-db01 10.40.2.20      [spoke-api VNet, Korea Central]
                                        └─► Private Endpoint 10.40.2.5 ─► Blob Storage (public access disabled)
vm-web01/02 ─► Service Endpoint ─► Log storage account
DNS: parent zone ─► application zone (apex alias to the public LB) ─► delegated dev zone
```

| Area | Implementation |
| ---- | -------------- |
| Network | Hub-spoke with 3 VNets in `10.40.0.0/16`, hub peered to both spokes (one global peering), no spoke-to-spoke peering |
| Routing | UDRs send spoke-to-spoke traffic through a Linux NVA in the hub |
| Security | NSG rules based on Application Security Groups, no public IPs on NICs (Azure Policy, Deny), admin access through Azure Bastion |
| Load balancing | Standard public LB for the web tier, Standard internal LB for the API tier |
| Outbound | NAT Gateway per region for a fixed outbound IP |
| Storage | Private Endpoint + `privatelink.blob.core.windows.net` zone for app data, service endpoint + service endpoint policy for logs, shared key access disabled |
| Identity | VM system-assigned managed identities with least-privilege data-plane RBAC on storage |
| DNS | Private zone with auto-registration on every VNet, public zones with an alias record and NS delegation |

## Repository layout

```
.
├── modules/                       Reusable modules (no provider block, no environment values)
│   ├── virtual-network/           VNet, subnets, NSG/route table associations
│   ├── network-security-group/    NSG and rules (ASG support)
│   ├── linux-virtual-machine/     NIC, Linux VM, ASG and backend pool associations
│   ├── load-balancer/             Standard public or internal LB
│   └── storage-account/           Storage account with a security baseline
├── stacks/                        Root modules, each with its own state
│   ├── common.tfvars              Required tags shared by every stack
│   ├── 00-foundation/             Resource groups and Azure Policy
│   ├── 10-dns/                    Public and private DNS zones (long-lived)
│   ├── 20-network/                VNets, peering, NSGs, ASGs, UDRs, NAT Gateway, Bastion, private DNS links
│   └── 30-workload/               VMs, load balancers, storage, private endpoint, RBAC, apex record
├── .checkov.yaml                  Checkov configuration
├── .tflint.hcl                    TFLint rules
└── .github/workflows/terraform-ci.yml   CI: fmt, validate, tflint, checkov
```

Dependency order: `00-foundation` → `10-dns` → `20-network` → `30-workload`. Later stacks look up resources from earlier stacks with **data sources** by name instead of reading their state files.

## Prerequisites

| Tool | Version | Purpose |
| ---- | ------- | ------- |
| Terraform | >= 1.9 (tested with 1.17.2) | IaC engine |
| Azure CLI | latest | Authentication used by the provider (`az login`) |
| TFLint + azurerm ruleset | 0.66.0 / 0.33.0 | Linting |
| Checkov | 3.4.14 | Security and misconfiguration scanning |

Sign in and select the subscription. The subscription ID is read from the active `az login` session, so it is never typed or committed:

```bash
az login
export ARM_SUBSCRIPTION_ID="$(az account show --query id -o tsv)"
export TF_VAR_subscription_id="$ARM_SUBSCRIPTION_ID"
```

`ARM_SUBSCRIPTION_ID` is used by the azurerm provider, and `TF_VAR_subscription_id` is used to build the IDs in the `import` blocks.

## Workflow

Run each stack in order:

```bash
cd stacks/20-network
terraform init
terraform plan -var-file=../common.tfvars -out=tfplan
terraform apply tfplan
```

Always apply a saved plan, so what runs is exactly what was reviewed.

## Brownfield import

Each stack has an `imports.tf` file with `import {}` blocks. On the first `plan`, Terraform reads the existing Azure resources and shows the difference from the code. The target is **0 to add, 0 to destroy**, with only small intentional updates. After a successful `apply`, `imports.tf` can be removed.

Plan results when the code was written (2 Dec 2026):

| Stack | Import | Add | Change | Destroy | Changes |
| ----- | -----: | --: | -----: | ------: | ------- |
| 00-foundation | 7 | 0 | 5 | 0 | `owner`/`env` tags on resource groups |
| 10-dns | 11 | 0 | 7 | 0 | Tags, DMARC record as a single string |
| 20-network | 58 | 0 | 7 | 0 | Tags |
| 30-workload | 37 | 0 | 3 | 0 | Storage hardening, tag on the apex record |

## Cost saving

In `stacks/20-network/terraform.tfvars`, toggle `enabled` under `nat_gateways` and `bastion`, then apply. The NAT Gateway is only needed when VMs need internet access for package installs, and Bastion only for interactive SSH.

DNS zones, the public LB IP, and storage accounts use `prevent_destroy`. Deleting them has to be deliberate (remove the `lifecycle` block first), because a recreated zone can get different name servers and break the delegation at the registrar.

## State

State is stored **locally** (`terraform.tfstate` in each stack, never committed). As a result:

- Back up the state files. If they are lost, resources have to be imported again.
- Do not run two `apply` operations on the same stack at the same time.

For team or CI use, add an `azurerm` backend (dedicated storage account, `use_azuread_auth = true`, versioning and soft delete), then run `terraform init -migrate-state`.

## Local checks (same as CI)

```bash
terraform fmt -check -recursive
tflint --init && tflint --recursive --config "$PWD/.tflint.hcl"
checkov -d . --config-file .checkov.yaml --quiet
```

## Checkov exceptions

Skipped checks are listed in `.checkov.yaml`:

| Check | Reason |
| ----- | ------ |
| CKV_AZURE_50 | The VM agent is needed for Run Command and monitoring agents |
| CKV2_AZURE_1 | Encryption uses Microsoft-managed keys. Customer-managed keys need Key Vault and key rotation, which is out of scope |
| CKV_AZURE_206 | LRS is enough here because the data can be recreated. Production would use ZRS or GRS |
| CKV_AZURE_33 | Queue service is not used |
| CKV2_AZURE_33 | Not every account uses a private endpoint. The log account uses a service endpoint by design |
| CKV_AZURE_59 | Public network access is set per account. Accounts with public access still use default action Deny with VNet rules |
| CKV2_AZURE_21 | Blob read logging (diagnostic settings to Log Analytics) is not enabled to keep costs down |
