terraform {
  required_version = ">= 1.5.7"
}

provider "aws" {
  region = "ap-south-1"
}

module "vpc" {
  source = "../../"

  environment = "dev"
  # Keep defaults for quick local/dev bootstrapping.
}
