variable "name" {
  description = "Name of the S3 bucket"
  type        = string
}

variable "system" {
  description = "Backstage system this bucket belongs to"
  type        = string
}

variable "owner" {
  description = "Backstage owner team for this bucket"
  type        = string
}

variable "versioning" {
  description = "Enable versioning"
  type        = bool
  default     = true
}

variable "kms_key_id" {
  description = "KMS key for encryption"
  type        = string
  default     = null
}

variable "tags" {
  description = "Additional tags"
  type        = map(string)
  default     = {}
}
