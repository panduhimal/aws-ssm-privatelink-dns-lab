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

output "public_instance_id" {
  description = "The ID of the public ec2."
  value       = module.compute.public_instance_id
}

output "public_instance_ip" {
  description = "The IP address of the public ec2."
  value       = module.compute.public_instance_ip
}

output "private_rt_id" {
  description = "The ID of the Private Route Table."
  value       = module.vpc.private_rt_id
}

output "private_subnet_id" {
  description = "The ID of the Private Subnet."
  value       = module.vpc.private_subnet_id
}

output "private_instance_id" {
  description = "The ID of the private ec2."
  value       = module.compute.private_instance_id
}
