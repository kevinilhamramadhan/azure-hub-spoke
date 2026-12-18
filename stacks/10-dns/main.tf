locals {
  app_zone_name = "${var.app_subdomain}.${var.parent_zone_name}"
  dev_zone_name = "${var.dev_subdomain}.${local.app_zone_name}"
}

resource "azurerm_dns_zone" "parent" {
  name                = var.parent_zone_name
  resource_group_name = var.resource_group_name
  tags                = var.tags

  lifecycle {
    prevent_destroy = true
  }
}

resource "azurerm_dns_zone" "app" {
  name                = local.app_zone_name
  resource_group_name = var.resource_group_name
  tags                = var.tags

  lifecycle {
    prevent_destroy = true
  }
}

resource "azurerm_dns_ns_record" "app_delegation" {
  name                = var.app_subdomain
  zone_name           = azurerm_dns_zone.parent.name
  resource_group_name = var.resource_group_name
  ttl                 = 3600
  records             = tolist(azurerm_dns_zone.app.name_servers)
  tags                = var.tags
}

resource "azurerm_dns_cname_record" "app" {
  for_each = var.app_cname_records

  name                = each.key
  zone_name           = azurerm_dns_zone.app.name
  resource_group_name = var.resource_group_name
  ttl                 = 300
  record              = each.value
  tags                = var.tags
}

resource "azurerm_dns_txt_record" "app_spf" {
  name                = "@"
  zone_name           = azurerm_dns_zone.app.name
  resource_group_name = var.resource_group_name
  ttl                 = 3600
  tags                = var.tags

  record {
    value = "v=spf1 -all"
  }
}

resource "azurerm_dns_txt_record" "app_dmarc" {
  name                = "_dmarc"
  zone_name           = azurerm_dns_zone.app.name
  resource_group_name = var.resource_group_name
  ttl                 = 3600
  tags                = var.tags

  record {
    value = "v=DMARC1; p=reject"
  }
}

resource "azurerm_dns_zone" "dev" {
  name                = local.dev_zone_name
  resource_group_name = var.resource_group_name
  tags                = var.tags

  lifecycle {
    prevent_destroy = true
  }
}

resource "azurerm_dns_ns_record" "dev_delegation" {
  name                = var.dev_subdomain
  zone_name           = azurerm_dns_zone.app.name
  resource_group_name = var.resource_group_name
  ttl                 = 3600
  records             = tolist(azurerm_dns_zone.dev.name_servers)
  tags                = var.tags
}

resource "azurerm_dns_a_record" "dev" {
  for_each = var.dev_a_records

  name                = each.key
  zone_name           = azurerm_dns_zone.dev.name
  resource_group_name = var.resource_group_name
  ttl                 = 3600
  records             = each.value
  tags                = var.tags
}

resource "azurerm_private_dns_zone" "internal" {
  name                = var.private_zone_name
  resource_group_name = var.resource_group_name
  tags                = var.tags
}
