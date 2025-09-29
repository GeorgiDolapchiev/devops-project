output "db_endpoint" {
  description = "Postgres endpoint"
  value       = aws_db_instance.postgres.endpoint
}