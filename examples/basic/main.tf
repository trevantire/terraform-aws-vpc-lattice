provider "aws" {
  region = "us-east-1"
}

# Fetch existing VPCs to associate
data "aws_vpcs" "app" {
  tags = {
    Environment = "staging"
  }
}

module "vpc_lattice" {
  source = "../../"

  tags = {
    Environment = "staging"
    ManagedBy   = "terraform"
  }

  service_networks = {
    main = {
      name       = "staging-network"
      auth_type  = "AWS_IAM"
      vpc_associations = [
        for vpc_id in data.aws_vpcs.app.ids : {
          vpc_id = vpc_id
        }
      ]
    }
  }

  services = {
    api = {
      name      = "staging-api"
      auth_type = "AWS_IAM"
    }
  }

  target_groups = {
    api_instances = {
      name   = "api-targets"
      type   = "INSTANCE"
      port   = 8080
      protocol = "HTTP"
      vpc_id = data.aws_vpcs.app.ids[0]
      health_check = {
        path                = "/health"
        healthy_threshold_count   = 2
        unhealthy_threshold_count = 3
        interval_seconds          = 15
        timeout_seconds           = 5
      }
    }
  }

  listeners = {
    api_http = {
      name             = "api-listener"
      service_key      = "api"
      protocol         = "HTTP"
      port             = 80
      target_group_key = "api_instances"
    }
  }
}

output "service_network_id" {
  value = module.vpc_lattice.service_network_ids["main"]
}

output "api_service_dns" {
  value = module.vpc_lattice.service_dns_entries["api"]
}
