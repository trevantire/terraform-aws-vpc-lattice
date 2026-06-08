variable "name" {
  description = "Name of the VPC Lattice service network"
  type        = string
}

variable "auth_type" {
  description = "Authentication type for the service network (AWS_IAM or NONE)"
  type        = string
  default     = "AWS_IAM"

  validation {
    condition     = contains(["AWS_IAM", "NONE"], var.auth_type)
    error_message = "auth_type must be AWS_IAM or NONE"
  }
}

variable "tags" {
  description = "Tags to apply to all resources"
  type        = map(string)
  default     = {}
}

variable "vpc_associations" {
  description = "List of VPCs to associate with the service network"
  type = list(object({
    vpc_id             = string
    security_group_ids = optional(list(string), [])
  }))
  default = []
}

variable "allow_external" {
  description = "If true, creates an auth policy allowing unauthenticated access"
  type        = bool
  default     = false
}
