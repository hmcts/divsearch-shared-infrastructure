module "application_insights" {
  source = "git@github.com:hmcts/terraform-module-application-insights?ref=4.x"

  product             = var.product
  env                 = var.env
  location            = azurerm_resource_group.divsearch.location
  resource_group_name = azurerm_resource_group.divsearch.name
  application_type    = "other"
  common_tags         = var.common_tags
  alert_limit_reached = var.env == "aat"
}

resource "azurerm_key_vault_secret" "application_insights_connection_string" {
  name         = "app-insights-connection-string"
  value        = module.application_insights.connection_string
  key_vault_id = module.key_vault.key_vault_id

  depends_on = [module.key_vault]
}
