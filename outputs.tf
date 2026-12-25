output "vpc_id" {
  description = "The ID of the main VPC."
  value       = module.vpc.vpc_id
}

output "igw_id" {
  description = "The ID of the Internet Gateway."
  value       = module.vpc.igw_id
}

output "public_rt_id" {
  description = "The ID of the Public Route Table."
  value       = module.vpc.public_rt_id
}

output "public_subnet_id" {
  description = "The ID of the Public Subnet."
  value       = module.vpc.public_subnet_id
}
