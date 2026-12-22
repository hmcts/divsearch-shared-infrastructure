data "azurerm_key_vault" "s2s" {
  name                = "s2s-${var.env}"
  resource_group_name = "rpe-service-auth-provider-${var.env}"
}

data "azurerm_key_vault_secret" "case_api_s2s_key" {
  name         = "microservicekey-divsearch-case-api"
  key_vault_id = data.azurerm_key_vault.s2s.id
}

resource "azurerm_key_vault_secret" "case_api_s2s_secret" {
  name         = "s2s-case-api-secret"
  value        = data.azurerm_key_vault_secret.case_api_s2s_key.value
  key_vault_id = module.key_vault.key_vault_id
}

data "azurerm_key_vault_secret" "frontend_s2s_key" {
  name         = "microservicekey-divsearch-frontend"
  key_vault_id = data.azurerm_key_vault.s2s.id
}

resource "azurerm_key_vault_secret" "frontend_s2s_secret" {
  name         = "frontend-s2s-secret"
  value        = data.azurerm_key_vault_secret.frontend_s2s_key.value
  key_vault_id = module.key_vault.key_vault_id
}
