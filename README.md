# terraform-aws-vpc-lattice

[![Terraform](https://img.shields.io/badge/Terraform-≥1.5-7B42BC.svg)](https://www.terraform.io/)
[![AWS Provider](https://img.shields.io/badge/AWS-≥5.0-FF9900.svg)](https://registry.terraform.io/providers/hashicorp/aws/latest)
[![License: MIT](https://img.shields.io/badge/License-MIT-blue.svg)](LICENSE)

Terraform module for AWS VPC Lattice — service networks, services, target groups, and listeners.

## Features

- **Service Networks** — Create and manage VPC Lattice service networks with VPC associations
- **Services** — Deploy VPC Lattice services with custom domains and TLS
- **Target Groups** — Configure instance, IP, and Lambda target groups with health checks
- **Listeners** — Set up HTTP/HTTPS listeners with forwarding rules
- **Auth Policies** — Optional unauthenticated access for service networks
- **Modular** — Service network is a reusable submodule

## Quick Start

```hcl
module "vpc_lattice" {
  source = "trevantire/vpc-lattice/aws"

  tags = {
    Environment = "production"
  }

  service_networks = {
    main = {
      name = "prod-network"
      vpc_associations = [{
        vpc_id = "vpc-0abc1234"
      }]
    }
  }

  services = {
    api = {
      name = "my-api"
    }
  }

  target_groups = {
    api_targets = {
      name   = "api-instances"
      port   = 8080
      vpc_id = "vpc-0abc1234"
      health_check = {
        path = "/health"
      }
    }
  }

  listeners = {
    api_http = {
      name             = "http"
      service_key      = "api"
      protocol         = "HTTP"
      target_group_key = "api_targets"
    }
  }
}
```

See [`examples/basic`](examples/basic/) for a complete working example.

## Module Structure

```
.
├── main.tf                          # Root module: services, target groups, listeners
├── variables.tf                     # Input variables
├── outputs.tf                       # Output values
├── modules/
│   └── service_network/
│       ├── main.tf                  # Service network + VPC associations + auth policy
│       ├── variables.tf
│       └── outputs.tf
└── examples/
    └── basic/
        └── main.tf                  # Working example
```

## Inputs

| Name | Type | Default | Description |
|---|---|---|---|
| `tags` | `map(string)` | `{}` | Default tags for all resources |
| `service_networks` | `map(object)` | `{}` | Service networks to create |
| `services` | `map(object)` | `{}` | VPC Lattice services |
| `target_groups` | `map(object)` | `{}` | Target groups |
| `listeners` | `map(object)` | `{}` | Listeners |

## Outputs

| Name | Description |
|---|---|
| `service_network_ids` | Map of service network keys → IDs |
| `service_network_arns` | Map of service network keys → ARNs |
| `service_ids` | Map of service keys → IDs |
| `service_dns_entries` | Map of service keys → DNS entries |
| `target_group_ids` | Map of target group keys → IDs |
| `listener_ids` | Map of listener keys → IDs |

## Requirements

- Terraform ≥ 1.5
- AWS Provider ≥ 5.0
- AWS account with VPC Lattice enabled in target region

## License

MIT — see [LICENSE](LICENSE).

<!-- history: 2026-06-04 -->
