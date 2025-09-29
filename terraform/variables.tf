variable "aws_region" {
  description = "AWS region"
  default     = "eu-central-1"
}

variable "db_username" {
  description = "Postgres username"
  default     = "postgres"
}

variable "db_password" {
  description = "Postgres password"
  default     = "postgres123"
}

variable "db_name" {
  description = "Postgres database name"
  default     = "postgres"
}