locals {
  bucket_name = "${var.name}-${var.environment}-storage"
}

resource "random_string" "suffix" {
  length  = 8
  special = false
  upper   = false
  keepers = {
    name        = var.name
    environment = var.environment
  }
}

resource "null_resource" "storage" {
  triggers = {
    bucket_name    = local.bucket_name
    retention_days = var.retention_days
  }
}
