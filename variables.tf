variable "common_tags" {
  type = map(string)
}

variable "product" {
  default = "ctam"
}

variable "env" {}

variable "tenant_id" {}

variable "location" {
  default = "UK South"
}

variable "jenkins_AAD_objectId" {
  description = "(Required) The Azure AD object ID of a user, service principal or security group in the Azure Active Directory tenant for the vault. The object ID must be unique for the list of access policies."
}

variable "product_group_name" {
  description = "Azure AD group granted access to the key vault"
  default     = "DTS CTAM dev"
}
