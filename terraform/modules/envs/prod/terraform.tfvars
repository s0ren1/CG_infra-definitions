region           = "us-east-1"
db_username      = "prodadmin"
db_password      = "superSecretProd!" # manage via AWS Secrets Manager or Vault
db_security_groups = ["sg-abcdef0123456789a"]
db_subnet_group    = "prod-db-subnet-group"

tags = {
  Environment = "prod"
  Project     = "webshop"
  Compliance  = "pci-dss"
}
