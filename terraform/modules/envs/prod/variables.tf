variable "region" {
  description = "AWS region to deploy resources"
  type        = string
  default     = "us-east-1"
}

variable "db_username" {
  description = "Master username for the Postgres DB"
  type        = string
}

variable "db_password" {
  description = "Master password for the Postgres DB"
  type        = string
  sensitive   = true
}

variable "db_security_groups" {
  description = "List of security group IDs for DB access"
  type        = list(string)
  default     = []
}

variable "db_subnet_group" {
  description = "DB subnet group name"
  type        = string
  default     = null
}

variable "tags" {
  description = "Common tags applied to all resources"
  type        = map(string)
  default     = {
    Environment = "prod"
  }
}
