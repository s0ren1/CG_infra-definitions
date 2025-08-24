variable "identifier" {
  description = "RDS instance identifier"
  type        = string
}

variable "system" {
  description = "Backstage system this DB belongs to"
  type        = string
}

variable "owner" {
  description = "Backstage owner team for this DB"
  type        = string
}

variable "engine_version" {
  description = "Postgres engine version"
  type        = string
  default     = "15.4"
}

variable "instance_class" {
  description = "Instance type"
  type        = string
  default     = "db.t3.micro"
}

variable "allocated_storage" {
  description = "Storage (GB)"
  type        = number
  default     = 20
}

variable "username" {
  description = "Master username"
  type        = string
}

variable "password" {
  description = "Master password"
  type        = string
  sensitive   = true
}

variable "db_name" {
  description = "Initial database name"
  type        = string
  default     = "appdb"
}

variable "skip_final_snapshot" {
  description = "Skip final snapshot on delete"
  type        = bool
  default     = true
}

variable "vpc_security_group_ids" {
  description = "Security group IDs"
  type        = list(string)
  default     = []
}

variable "db_subnet_group_name" {
  description = "Subnet group for the RDS instance"
  type        = string
  default     = null
}

variable "tags" {
  description = "Additional tags"
  type        = map(string)
  default     = {}
}
