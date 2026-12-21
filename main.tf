resource "azurerm_resource_group" "divsearch" {
  name     = "${var.product}-${var.env}"
  location = var.location
  tags     = var.common_tags
}
