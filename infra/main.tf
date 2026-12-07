locals {
  tags = {
    environment = var.environment
    managed_by  = "terraform"
    repo        = "mta-sts-site"
  }

  # Resource ID of the $web container that static website hosting creates.
  # Used by storage_container_id (storage_container_name is deprecated in azurerm 4.x).
  web_container_id = "${azurerm_storage_account.site.id}/blobServices/default/containers/$web"
}

resource "azurerm_resource_group" "this" {
 					 name     = "rg-mtasts-${var.environment}-uks"
  	location = var.location
  		tags     = local.tags
}

resource "azurerm_storage_account" "site" {
  name                            = var.storage_account_name
  resource_group_name             = azurerm_resource_group.this.name
  location                        = azurerm_resource_group.this.location
  account_tier                    = "Standard"
  account_replication_type        = "LRS"
  min_tls_version                 = "TLS1_2"
  https_traffic_only_enabled      = true
  allow_nested_items_to_be_public = false
  tags                            = local.tags
}

resource "azurerm_storage_account_static_website" "site" {
  storage_account_id = azurerm_storage_account.site.id
  index_document     = "index.html"
}

resource "azurerm_storage_blob" "index" {
  name                 = "index.html"
  storage_container_id = local.web_container_id
  type                 = "Block"
  source               = "${path.module}/../site/index.html"
  content_type         = "text/html"
  content_md5          = filemd5("${path.module}/../site/index.html")
  depends_on           = [azurerm_storage_account_static_website.site]
}

resource "azurerm_storage_blob" "policy" {
  name                 = ".well-known/mta-sts.txt"
  storage_container_id = local.web_container_id
  type                 = "Block"
  source               = "${path.module}/../site/mta-sts.txt"
  content_type         = "text/plain"
  content_md5          = filemd5("${path.module}/../site/mta-sts.txt")
  depends_on           = [azurerm_storage_account_static_website.site]
}
