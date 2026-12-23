
output "primary_vpc_id" {
  description = "VPC ID in the primary AWS region."
  value       = aws_vpc.primary.id
}

output "secondary_vpc_id" {
  description = "VPC ID in the secondary AWS region."
  value       = aws_vpc.secondary.id
}

output "cross_region_peering_id" {
  description = "Cross-region VPC peering connection ID."
  value       = aws_vpc_peering_connection.cross_region.id
}
