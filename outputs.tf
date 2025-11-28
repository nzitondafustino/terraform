output "hello_world" {
  description = "Hello world output"
  value       = "Hello World"
}

output "vpc_id" {
  description = "VPC id as string"
  value       = aws_vpc.vpc.id
}

output "vpc_1_id" {
  value = module.vpc_1.vpc_id
}

output "vpc_2_id" {
  value = module.vpc_2.vpc_id
}
