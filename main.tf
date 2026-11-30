provider "azurerm" {
  features {}
}

data "azurerm_user_assigned_identity" "jenkins" {
  name                = "jenkins-${var.env}-mi"
  resource_group_name = "managed-identities-${var.env}-rg"
}

resource "azurerm_resource_group" "rg" {
  name     = "${var.product}-${var.env}"
  location = var.location

  tags = var.common_tags
}

module "key-vault" {
  source              = "git@github.com:hmcts/cnp-module-key-vault?ref=master"
  product             = var.product
  env                 = var.env
  tenant_id           = var.tenant_id
  object_id           = var.jenkins_AAD_objectId
  jenkins_object_id   = data.azurerm_user_assigned_identity.jenkins.principal_id
  resource_group_name = azurerm_resource_group.rg.name

  product_group_name           = var.product_group_name
  common_tags                  = var.common_tags
  create_managed_identity      = true
  grant_preview_jenkins_access = var.env == "aat"
}
