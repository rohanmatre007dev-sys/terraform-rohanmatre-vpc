terraform {
  required_version = ">= 1.5.7"
}

provider "aws" {
  region = "ap-south-1"
}

module "vpc" {
  source = "../../"

  environment      = "prod"
  cidr             = "10.10.0.0/16"
  public_subnets   = ["10.10.1.0/24", "10.10.2.0/24", "10.10.3.0/24"]
  private_subnets  = ["10.10.11.0/24", "10.10.12.0/24", "10.10.13.0/24"]
  database_subnets = ["10.10.21.0/24", "10.10.22.0/24", "10.10.23.0/24"]

  tags = {
    Project = "platform"
  }
}
