variable "instance_type" {
  description = "The instance type of EC2."
  type        = string
}

variable "public_subnet_id" {
  description = "The ID of the Public Subnet."
  type        = string
}

variable "private_subnet_id" {
  description = "The ID of the Private Subnet."
  type        = string
}

variable "iam_instance_profile_name" {
  description = "The name of ec2 instance profile."
  type        = string
}

variable "vpc_id" {
  description = "The ID of the VPC."
  type        = string
}
