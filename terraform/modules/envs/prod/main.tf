terraform {
  required_version = ">= 1.5.0"
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
  backend "s3" {
    bucket         = "mycompany-terraform-state-prod"
    key            = "infra/terraform.tfstate"
    region         = "us-east-1"
    dynamodb_table = "terraform-locks-prod"
    encrypt        = true
  }
}

provider "aws" {
  region = var.region
}

module "product_media_bucket" {
  source = "../../modules/s3_bucket"

  name   = "prod-product-media"
  system = "webshop-system"
  owner  = "team-webshop"

  versioning = true
  tags       = var.tags
}

module "payments_postgres" {
  source = "../../modules/rds_postgres"

  identifier             = "prod-payments-db"
  system                 = "webshop-system"
  owner                  = "team-payments"
  username               = var.db_username
  password               = var.db_password
  db_name                = "payments"
  vpc_security_group_ids = var.db_security_groups
  db_subnet_group_name   = var.db_subnet_group
  skip_final_snapshot    = false
  tags                   = var.tags
}
