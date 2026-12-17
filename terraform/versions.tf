terraform {
  required_version = ">= 1.5.0"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
    docker = {
      source  = "kreuzwerker/docker"
      version = "~> 3.0"
    }
  }

  backend "local" {
    path = "/mnt/c/devops/tfstate/facil-solidario/terraform.tfstate"
  }
}

provider "aws" {
  region                      = var.regiao
  access_key                  = "test"
  secret_key                  = "test"
  s3_use_path_style           = true
  skip_credentials_validation = true
  skip_metadata_api_check     = true
  skip_requesting_account_id  = true

  endpoints {
    ec2 = var.endpoint_localstack
    iam = var.endpoint_localstack
    sts = var.endpoint_localstack
  }
}

provider "docker" {}
