variable "tags" {
  description = "Default tags applied to all resources"
  type        = map(string)
  default     = {}
}

# -----------------------------------------------------------------------------
# Service Networks
# -----------------------------------------------------------------------------

variable "service_networks" {
  description = "Map of VPC Lattice service networks to create"
  type = map(object({
    name       = string
    auth_type  = optional(string, "AWS_IAM")
    tags       = optional(map(string), {})
    allow_external = optional(bool, false)
    vpc_associations = optional(list(object({
      vpc_id             = string
      security_group_ids = optional(list(string), [])
    })), [])
  }))
  default = {}
}

# -----------------------------------------------------------------------------
# Services
# -----------------------------------------------------------------------------

variable "services" {
  description = "Map of VPC Lattice services to create"
  type = map(object({
    name               = string
    auth_type          = optional(string, "AWS_IAM")
    certificate_arn    = optional(string)
    custom_domain_name = optional(string)
    tags               = optional(map(string), {})
  }))
  default = {}
}

# -----------------------------------------------------------------------------
# Target Groups
# -----------------------------------------------------------------------------

variable "target_groups" {
  description = "Map of VPC Lattice target groups"
  type = map(object({
    name            = string
    type            = optional(string, "INSTANCE")
    port            = optional(number, 80)
    protocol        = optional(string, "HTTP")
    protocol_version = optional(string, "HTTP1")
    vpc_id          = string
    tags            = optional(map(string), {})
    health_check = optional(object({
      path                      = optional(string, "/")
      port                      = optional(number)
      protocol                  = optional(string, "HTTP")
      protocol_version          = optional(string, "HTTP1")
      healthy_threshold_count   = optional(number, 2)
      unhealthy_threshold_count = optional(number, 2)
      interval_seconds          = optional(number, 30)
      timeout_seconds           = optional(number, 5)
    }))
  }))
  default = {}
}

# -----------------------------------------------------------------------------
# Listeners
# -----------------------------------------------------------------------------

variable "listeners" {
  description = "Map of VPC Lattice listeners"
  type = map(object({
    name                = string
    service_key         = string
    protocol            = string
    port                = optional(number)
    target_group_key    = string
    weight              = optional(number, 100)
    tags                = optional(map(string), {})
  }))
  default = {}
}
