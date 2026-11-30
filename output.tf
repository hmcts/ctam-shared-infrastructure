output "key_vault_name" {
  value = module.key-vault.key_vault_name
}

output "key_vault_uri" {
  value = module.key-vault.key_vault_uri
}

# ctam-<env>-mi: client ID goes in the ctam service account in cnp-flux-config (workload identity)
output "managed_identity_client_id" {
  value = one(module.key-vault.managed_identity_clientid)
}

output "managed_identity_object_id" {
  value = one(module.key-vault.managed_identity_objectid)
}
