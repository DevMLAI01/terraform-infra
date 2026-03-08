# EC2 Instances — managed by Terraform
# This file is monitored by the Autonomous SRE FinOps Orchestrator

terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
}

provider "aws" {
  region = var.aws_region
}

variable "aws_region" {
  default = "ap-south-1"
}

# POC instance — aws-noc-poc-v0001
# Created for Network Operations Center proof-of-concept testing
resource "aws_instance" "noc_poc_v0001" {
  ami           = "ami-0f58b397bc5c1f2e8"
  instance_type = "t3.micro"
  count         = 0

  tags = {
    Name        = "aws-noc-poc-v0001"
    Environment = "poc"
    Project     = "network-operations-center"
    ManagedBy   = "terraform"
  }
}