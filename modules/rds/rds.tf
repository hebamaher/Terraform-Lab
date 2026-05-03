resource "aws_db_subnet_group" "mysql_subnet_group" {
  name       = "${var.env}-mysql-subnet-group"
  subnet_ids = var.private_subnet_ids

  tags = {
    Name = "${var.env}-mysql-subnet-group"
  }
}

resource "aws_db_instance" "mysql" {
  identifier           = "${var.env}-mysql-db"
  engine               = "mysql"
  engine_version       = "8.0"
  instance_class       = "db.t3.micro"
  allocated_storage    = 20

  db_name  = "appdb"
  username = var.db_username
  password = var.db_password

  db_subnet_group_name = aws_db_subnet_group.mysql_subnet_group.name

  publicly_accessible = false
  skip_final_snapshot = true

  tags = {
    Name = "${var.env}-mysql-db"
  }
}