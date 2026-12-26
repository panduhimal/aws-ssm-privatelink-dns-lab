output "vpc_id" {
  description = "The ID of the main VPC."
  value       = aws_vpc.main.id
}

output "igw_id" {
  description = "The ID of the Internet Gateway."
  value       = aws_internet_gateway.igw.id
}

output "public_rt_id" {
  description = "The ID of the Public Route Table."
  value       = aws_route_table.public_rt.id
}

output "public_subnet_id" {
  description = "The ID of the Public Subnet."
  value       = aws_subnet.public_subnet.id
}

output "private_rt_id" {
  description = "The ID of the Private Route Table."
  value       = aws_route_table.private_rt.id
}

output "private_subnet_id" {
  description = "The ID of the Private Subnet."
  value       = aws_subnet.private_subnet.id
}
