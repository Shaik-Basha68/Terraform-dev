output "vpc_id" {
  value       = aws_vpc.main.id
  description = "The ID of the VPC"
}

output "availability_zones" {
  value       = data.aws_availability_zones.available.names
  description = "List of available availability zones in the region"
}