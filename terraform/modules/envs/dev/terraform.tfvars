region           = "us-east-1"
db_username      = "devadmin"
db_password      = "changeme123!" # replace with secret manager reference in real use
db_security_groups = ["sg-0123456789abcdef0"]
db_subnet_group    = "dev-db-subnet-group"

tags = {
  Environment = "dev"
  Project     = "webshop"
}
