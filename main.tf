terraform {
  required_version = ">= 1.5"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = ">= 5.0"
    }
  }
}

# -----------------------------------------------------------------------------
# VPC Lattice Service Network
# -----------------------------------------------------------------------------

module "service_network" {
  source = "./modules/service_network"

  for_each = var.service_networks

  name               = each.value.name
  auth_type          = lookup(each.value, "auth_type", "AWS_IAM")
  tags               = merge(var.tags, lookup(each.value, "tags", {}))
  vpc_associations   = lookup(each.value, "vpc_associations", [])
  allow_external     = lookup(each.value, "allow_external", false)
}

# -----------------------------------------------------------------------------
# VPC Lattice Services
# -----------------------------------------------------------------------------

resource "aws_vpclattice_service" "this" {
  for_each = var.services

  name               = each.value.name
  auth_type          = lookup(each.value, "auth_type", "AWS_IAM")
  certificate_arn    = lookup(each.value, "certificate_arn", null)
  custom_domain_name = lookup(each.value, "custom_domain_name", null)

  tags = merge(var.tags, lookup(each.value, "tags", {}))
}

# -----------------------------------------------------------------------------
# VPC Lattice Target Groups
# -----------------------------------------------------------------------------

resource "aws_vpclattice_target_group" "this" {
  for_each = var.target_groups

  name = each.value.name
  type = lookup(each.value, "type", "INSTANCE")

  config {
    port             = lookup(each.value, "port", 80)
    protocol         = lookup(each.value, "protocol", "HTTP")
    protocol_version = lookup(each.value, "protocol_version", "HTTP1")
    vpc_identifier   = each.value.vpc_id

    health_check {
      enabled                       = lookup(each.value, "health_check", null) != null
      path                          = lookup(lookup(each.value, "health_check", {}), "path", "/")
      port                          = lookup(lookup(each.value, "health_check", {}), "port", null)
      protocol                      = lookup(lookup(each.value, "health_check", {}), "protocol", "HTTP")
      protocol_version              = lookup(lookup(each.value, "health_check", {}), "protocol_version", "HTTP1")
      healthy_threshold_count       = lookup(lookup(each.value, "health_check", {}), "healthy_threshold_count", 2)
      unhealthy_threshold_count     = lookup(lookup(each.value, "health_check", {}), "unhealthy_threshold_count", 2)
      interval_seconds              = lookup(lookup(each.value, "health_check", {}), "interval_seconds", 30)
      timeout_seconds               = lookup(lookup(each.value, "health_check", {}), "timeout_seconds", 5)
    }
  }

  tags = merge(var.tags, lookup(each.value, "tags", {}))
}

# -----------------------------------------------------------------------------
# VPC Lattice Listeners
# -----------------------------------------------------------------------------

resource "aws_vpclattice_listener" "this" {
  for_each = var.listeners

  name               = each.value.name
  protocol           = each.value.protocol
  port               = lookup(each.value, "port", null)
  service_identifier = aws_vpclattice_service.this[each.value.service_key].id

  default_action {
    forward {
      target_groups {
        target_group_identifier = aws_vpclattice_target_group.this[each.value.target_group_key].id
        weight                  = lookup(each.value, "weight", 100)
      }
    }
  }

  tags = merge(var.tags, lookup(each.value, "tags", {}))
}
