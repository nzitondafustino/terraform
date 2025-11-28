output "vpc_id" {
  description = "VPC id"
  value       = aws_vpc.vpc_module.id
}