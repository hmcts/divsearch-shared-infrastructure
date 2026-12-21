data "azurerm_user_assigned_identity" "jenkins" {
  name                = "jenkins-${var.env}-mi"
  resource_group_name = "managed-identities-${var.env}-rg"
}

module "key_vault" {
  source = "git@github.com:hmcts/cnp-module-key-vault?ref=master"

  product                      = var.product
  env                          = var.env
  location                     = azurerm_resource_group.divsearch.location
  resource_group_name          = azurerm_resource_group.divsearch.name
  object_id                    = var.jenkins_AAD_objectId
  jenkins_object_id            = data.azurerm_user_assigned_identity.jenkins.principal_id
  product_group_name           = "dcd_divorce"
  common_tags                  = var.common_tags
  create_managed_identity      = true
  grant_preview_jenkins_access = var.env == "aat"
}
