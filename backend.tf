terraform {
  required_version = ">= 1.5.0"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
    helm = {
      source  = "hashicorp/helm"
      version = "~> 2.12"
    }
    kubernetes = {
      source  = "hashicorp/kubernetes"
      version = "~> 2.27"
    }
  }

  # Розкоментуйте після створення S3 та DynamoDB і виконайте: terraform init -migrate-state
  # backend "s3" {
  #   bucket         = "REPLACE_WITH_TFSTATE_BUCKET"
  #   key            = "final-project/terraform.tfstate"
  #   region         = "eu-central-1"
  #   dynamodb_table = "REPLACE_WITH_LOCK_TABLE"
  #   encrypt        = true
  # }
}
