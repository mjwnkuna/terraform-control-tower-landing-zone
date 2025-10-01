terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "6.12.0"
    }
  }
}

provider "aws" {
  region = "eu-west-1"

  default_tags {
    tags = {
      PlatformInfrastructure = "true"
      Owner                  = "platform@email.com"
      Tier                   = 0
    }
  }
}