locals {
  cluster_name = "${var.name}-${var.environment}"
}

resource "random_id" "cluster" {
  byte_length = 4
  keepers = {
    name        = var.name
    environment = var.environment
  }
}

resource "null_resource" "cluster" {
  triggers = {
    cluster_name = local.cluster_name
    node_count   = var.node_count
    region       = var.region
  }
}
