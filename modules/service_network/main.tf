resource "aws_vpclattice_service_network" "this" {
  name      = var.name
  auth_type = var.auth_type

  tags = var.tags
}

resource "aws_vpclattice_service_network_vpc_association" "this" {
  for_each = { for assoc in var.vpc_associations : assoc.vpc_id => assoc }

  service_network_identifier = aws_vpclattice_service_network.this.id
  vpc_identifier             = each.value.vpc_id
  security_group_ids         = each.value.security_group_ids

  tags = var.tags
}

# Optional: allow external access via auth policy
resource "aws_vpclattice_auth_policy" "this" {
  count = var.allow_external ? 1 : 0

  resource_identifier = aws_vpclattice_service_network.this.arn

  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Effect    = "Allow"
        Principal = "*"
        Action    = "vpc-lattice-svcs:Invoke"
        Resource  = "*"
      }
    ]
  })
}
