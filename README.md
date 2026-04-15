# helm-face-terraform

> **This repository is for testing purposes only.** It contains fake Terraform modules used to validate a doc generator that renders Terraform module definitions into documentation pages.

## Overview

This repository contains fake Terraform modules with no real cloud resources. The modules use `hashicorp/random` and `hashicorp/null` providers — no cloud credentials required. They are structured to mimic real-world Terraform module layouts so the doc generator can be tested against realistic HCL.

## Prerequisites

- [Terraform](https://www.terraform.io/downloads) >= 1.5.0

## Usage

```hcl
module "cloud_a" {
  source = "github.com/nvanthao/helm-face-terraform//modules/cloud-a"

  name        = "my-app"
  environment = "staging"
  node_count  = 3
  region      = "us-east-1"
}

module "cloud_b" {
  source = "github.com/nvanthao/helm-face-terraform//modules/cloud-b"

  name           = "my-app"
  environment    = "staging"
  retention_days = 30
}
```

## Modules

| Module | Source path | Description |
|--------|-------------|-------------|
| `cloud-a` | `//modules/cloud-a` | Fake cluster module (`random_id` + `null_resource`) |
| `cloud-b` | `//modules/cloud-b` | Fake storage module (`random_string` + `null_resource`) |

## Documentation

See [`docs/deployment-guide.md`](docs/deployment-guide.md) for module referencing and version pinning conventions.
