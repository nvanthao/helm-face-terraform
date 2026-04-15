# Deployment Guide

## Module Reference Convention

Terraform modules in this repo are consumed via GitHub source URLs. The `//` double-slash separates the repo from the subdirectory path within it.

**Repo:** `nvanthao/helm-face-terraform`

### Referencing a module

```hcl
module "cloud_a" {
  source = "github.com/nvanthao/helm-face-terraform//modules/cloud-a"

  name        = "my-app"
  environment = "production"
  node_count  = 5
  region      = "us-east-1"
}

module "cloud_b" {
  source = "github.com/nvanthao/helm-face-terraform//modules/cloud-b"

  name           = "my-app"
  environment    = "production"
  retention_days = 90
}
```

### Pinning to a version

Always pin to a specific ref in production to avoid unintended updates:

```hcl
module "cloud_a" {
  source = "github.com/nvanthao/helm-face-terraform//modules/cloud-a?ref=v1.0.0"
}
```

`ref` accepts any git ref: tag (`v1.0.0`), branch (`main`), or commit SHA.

### Available modules

| Module | Source path | Purpose |
|--------|-------------|---------|
| `cloud-a` | `//modules/cloud-a` | Fake cluster module (testing) |
| `cloud-b` | `//modules/cloud-b` | Fake storage module (testing) |

### After referencing

Run `terraform init` to download the module source before planning or applying.
