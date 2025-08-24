output "endpoint" {
  description = "The connection endpoint"
  value       = aws_db_instance.this.endpoint
}

output "identifier" {
  description = "The DB identifier"
  value       = aws_db_instance.this.id
}
