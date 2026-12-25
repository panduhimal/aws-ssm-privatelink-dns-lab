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
