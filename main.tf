# 1. Generate a random ID to ensure our S3 bucket name is globally unique
resource "random_id" "bucket_id" {
  byte_length = 4
}

# 2. Create the S3 Bucket for backups
resource "aws_s3_bucket" "db_backup_bucket" {
  bucket = "capstone-db-backup-${random_id.bucket_id.hex}"
  
  tags = {
    Name        = "Capstone Database Backups"
    Environment = "Dev"
  }
}

# 3. Create a Security Group (Firewall)
resource "aws_security_group" "db_sg" {
  name        = "capstone_db_sg"
  description = "Allow inbound MySQL traffic for GitHub Actions"

  # Inbound Rules: Allow MySQL traffic (Port 3306)
  ingress {
    from_port   = 3306
    to_port     = 3306
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"] # Note: We open this up so GitHub Actions can reach it.
  }

  # Outbound Rules: Allow all traffic out
  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }
}

# 4. Create the RDS MySQL Database
resource "aws_db_instance" "app_db" {
  allocated_storage      = 20
  engine                 = "mysql"
  engine_version         = "8.0"
  instance_class         = "db.t3.micro" # AWS Free Tier eligible
  identifier             = "capstone-mysql-db"
  username               = "admin"
  password               = "CapstoneSecurePass2026!" # Our master database password
  parameter_group_name   = "default.mysql8.0"
  skip_final_snapshot    = true # Allows us to easily delete the DB later without hanging
  publicly_accessible    = true # Required so our GitHub Actions runner can connect to it
  vpc_security_group_ids = [aws_security_group.db_sg.id]
}