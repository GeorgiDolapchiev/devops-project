resource "aws_db_subnet_group" "default" {
  name       = "rds-subnet-group"
  subnet_ids = data.aws_subnets.default.ids
}

data "aws_subnets" "default" {
  filter {
    name   = "default-for-az"
    values = ["true"]
  }
}

resource "aws_db_instance" "postgres" {
  identifier         = "devops-portfolio-db"
  allocated_storage  = 20
  engine             = "postgres"
  engine_version     = "15.3"
  instance_class     = "db.t3.micro"
  db_name               = var.db_name
  username           = var.db_username
  password           = var.db_password
  skip_final_snapshot = true
  publicly_accessible = true
  db_subnet_group_name = aws_db_subnet_group.default.name
}