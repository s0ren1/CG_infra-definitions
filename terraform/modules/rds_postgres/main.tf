resource "aws_db_instance" "this" {
  identifier             = var.identifier
  engine                 = "postgres"
  engine_version         = var.engine_version
  instance_class         = var.instance_class
  allocated_storage      = var.allocated_storage
  username               = var.username
  password               = var.password
  db_name                = var.db_name
  skip_final_snapshot    = var.skip_final_snapshot
  vpc_security_group_ids = var.vpc_security_group_ids
  db_subnet_group_name   = var.db_subnet_group_name

  tags = merge(
    var.tags,
    {
      Name                  = var.identifier
      "backstage.io/name"   = var.identifier
      "backstage.io/system" = var.system
      "backstage.io/owner"  = var.owner
    }
  )
}
