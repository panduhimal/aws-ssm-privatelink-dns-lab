variable "region" {
  description = "AWS region where resources is deployed."
  type        = string

  validation {
    condition     = contains(["ap-southeast-2", "us-east-1"], var.region)
    error_message = "The region must be either 'ap-southeast-2' or 'us-east-1'."
  }
}

variable "project_prefix" {
  description = "The project name."
  type        = string
  default     = "aws-ssm-privatelink-dns-lab"
}

variable "environment" {
  description = "The deployment environment."
  type        = string
  default     = "dev"

  validation {
    condition     = contains(["dev", "stage", "prod"], var.environment)
    error_message = "The environement must be 'dev', 'stage' or 'prod'."
  }
}

variable "vpc_cidr_block" {
  description = "CIDR block for the main VPC."
  type        = string

  validation {
    condition     = can(cidrhost(var.vpc_cidr_block, 0))
    error_message = "The CIDR Block must be a valid IPv4 address."
  }
}

variable "public_subnet_cidr" {
  description = "The CIDR Block for the Public Subnet."
  type        = string

  validation {
    condition     = can(cidrhost(var.public_subnet_cidr, 0))
    error_message = "The CIDR Block must be a vaild IPv4 address."
  }
}

variable "private_subnet_cidr" {
  description = "The CIDR Block for the Private Subnet."
  type        = string

  validation {
    condition     = can(cidrhost(var.private_subnet_cidr, 0))
    error_message = "The CIDR Block must be a vaild IPv4 address."
  }
}

variable "ec2_instance_type" {
  description = "The type of ec2 instance."
  type        = string

  validation {
    condition     = contains(["t2.micro", "t3.micro"], var.ec2_instance_type)
    error_message = "The instance type must be either 't2.micro' or 't3.micro'."
  }
}
