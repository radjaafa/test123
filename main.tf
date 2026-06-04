resource "terraform_data" "mutex" {
  lifecycle {
    precondition {
      condition     = !(var.rotate_backup && var.swap)
      error_message = "Cannot rotate backup and swap passwords at the same time."
    }
  }
}

resource "random_password" "primary" {
  length           = 24
  special          = true
  override_special = var.randover

  keepers = {
    version = "1"
  }
}

resource "random_password" "backup" {
  length           = 24
  special          = true
  override_special = var.randover

  keepers = {
    epoch = tostring(var.backup_rotation)
  }
}

resource "vault_kv_secret_v2" "passwords" {
  mount = var.vault_mount
  name  = var.secret_path

  data_json = jsonencode({
    active = var.swap ? random_password.backup.result : random_password.primary.result
    backup = var.swap ? random_password.primary.result : random_password.backup.result
  })
}
