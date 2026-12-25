provider "aws" {
  region = var.region

  default_tags {
    tags = {
      Project     = var.project_prefix
      Owner       = "panduhimal"
      ManagedBy   = "Terraform"
      Environment = var.environment
    }
  }
}
