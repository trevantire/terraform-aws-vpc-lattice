output "service_network_ids" {
  description = "Map of service network keys to their IDs"
  value       = { for k, v in module.service_network : k => v.service_network_id }
}

output "service_network_arns" {
  description = "Map of service network keys to their ARNs"
  value       = { for k, v in module.service_network : k => v.service_network_arn }
}

output "service_ids" {
  description = "Map of service keys to their IDs"
  value       = { for k, v in aws_vpclattice_service.this : k => v.id }
}

output "service_arns" {
  description = "Map of service keys to their ARNs"
  value       = { for k, v in aws_vpclattice_service.this : k => v.arn }
}

output "service_dns_entries" {
  description = "Map of service keys to their DNS entries"
  value       = { for k, v in aws_vpclattice_service.this : k => v.dns_entry }
}

output "target_group_ids" {
  description = "Map of target group keys to their IDs"
  value       = { for k, v in aws_vpclattice_target_group.this : k => v.id }
}

output "target_group_arns" {
  description = "Map of target group keys to their ARNs"
  value       = { for k, v in aws_vpclattice_target_group.this : k => v.arn }
}

output "listener_ids" {
  description = "Map of listener keys to their IDs"
  value       = { for k, v in aws_vpclattice_listener.this : k => v.id }
}

output "listener_arns" {
  description = "Map of listener keys to their ARNs"
  value       = { for k, v in aws_vpclattice_listener.this : k => v.arn }
}
