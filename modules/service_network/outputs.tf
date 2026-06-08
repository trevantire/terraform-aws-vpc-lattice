output "service_network_id" {
  description = "The ID of the service network"
  value       = aws_vpclattice_service_network.this.id
}

output "service_network_arn" {
  description = "The ARN of the service network"
  value       = aws_vpclattice_service_network.this.arn
}

output "service_network_name" {
  description = "The name of the service network"
  value       = aws_vpclattice_service_network.this.name
}

output "vpc_association_ids" {
  description = "Map of VPC IDs to their association IDs"
  value       = { for k, v in aws_vpclattice_service_network_vpc_association.this : k => v.id }
}
