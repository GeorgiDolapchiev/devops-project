# Data source for default subnets
data "aws_subnets" "default" {
  filter {
    name   = "default-for-az"
    values = ["true"]
  }
}

# RDS subnet group
resource "aws_db_subnet_group" "default" {
  name       = "rds-subnet-group"
  subnet_ids = data.aws_subnets.default.ids
}

# Data source for default VPC
data "aws_vpc" "default" {
  default = true
}

# Security group for RDS
resource "aws_security_group" "rds_sg" {
  name        = "devops-portfolio-rds-sg"
  description = "Security group for RDS PostgreSQL instance"
  vpc_id      = data.aws_vpc.default.id

  # Inbound rule for PostgreSQL (port 5432)
  ingress {
    description = "Allow PostgreSQL traffic"
    from_port   = 5432
    to_port     = 5432
    protocol    = "tcp"
    cidr_blocks = ["87.243.105.229/32"] # Replace with your IP or specific CIDR for security
  }

  # Outbound rule (allow all outbound traffic)
  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1" # All protocols
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name = "rds-security-group"
  }
}

# RDS instance
resource "aws_db_instance" "postgres" {
  identifier           = "devops-portfolio-db"
  allocated_storage    = 20
  engine               = "postgres"
  engine_version       = "11.22-rds.20240418"
  instance_class       = "db.t3.micro"
  db_name              = var.db_name
  username             = var.db_username
  password             = var.db_password
  skip_final_snapshot  = true
  publicly_accessible  = true
  db_subnet_group_name = aws_db_subnet_group.default.name
  vpc_security_group_ids = [aws_security_group.rds_sg.id] # Associate security group
}