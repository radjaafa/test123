output "vault_secret_path" {
  value = "${var.vault_mount}/${var.secret_path}"
}

output "active_password" {
  value     = jsondecode(vault_kv_secret_v2.passwords.data_json)["active"]
  sensitive = true
}

output "backup_password" {
  value     = jsondecode(vault_kv_secret_v2.passwords.data_json)["backup"]
  sensitive = true
}
