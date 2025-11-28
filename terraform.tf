terraform {
  required_version = "~> 1.13.0"
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = " ~> 6.21.0"
    }

    http = {
      source  = "hashicorp/http"
      version = "3.5.0"
    }

    local = {
      source  = "hashicorp/local"
      version = "2.6.1"
    }

    random = {
      source  = "hashicorp/random"
      version = "3.7.2"
    }

    tls = {
      source  = "hashicorp/tls"
      version = "4.1.0"
    }
  }
}

# terraform {
#   backend "local" {
#     path = "states/terraform.tfstate"
#   }
# }

# terraform {
#   backend "s3" {
#     bucket = "terraform-backend1010"
#     key    = "prod/aws_infra"
#     region = "us-east-1"
#   }
# }

# terraform {
#   backend "remote" {
#     hostname = "app.terraform.io"
#     organization = "fn-terraform-backend"
#     workspaces {
#       name = "my-app-app"
#     }
#   }
# }