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
