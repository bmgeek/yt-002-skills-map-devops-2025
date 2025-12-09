terraform {
  required_version = ">= 1.6.0"
  backend "s3" {}
  required_providers {
    aws = { source = "hashicorp/aws", version = "~> 5.0" }
  }
}

provider "aws" {
  region = var.region
}

variable "region" {
  type    = string
  default = "eu-central-1"
}

module "vpc" {
  source  = "terraform-aws-modules/vpc/aws"
  name    = "demo"
  cidr    = "10.20.0.0/16"
  azs     = ["eu-central-1a", "eu-central-1b", "eu-central-1c"]
  public_subnets  = ["10.20.10.0/24", "10.20.11.0/24", "10.20.12.0/24"]
  enable_nat_gateway = true
}
