terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "6.14.0"
    }
  }
  backend "s3" {
    bucket = "76s-vpc-module-test"
    key    = "vpc-test"
    region = "us-east-1"
    dynamodb_table = "76s-state-locking"
  }
}

provider "aws" {
  # Configuration options
  region = "us-east-1"
}
