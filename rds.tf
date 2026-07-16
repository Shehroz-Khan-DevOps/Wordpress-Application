# Specify the subnets in which rds instances will create
resource "aws_db_subnet_group" "db_subnet" {
  name       = "db_subnets"
  subnet_ids = [aws_subnet.private_subnet_az1.id, aws_subnet.private_subnet_az2.id] # Specify your subnet IDs
}

# Creating Database instance
resource "aws_db_instance" "wordpress" {
  identifier            = var.db_identifier
  engine                = var.db_engine
  instance_class        = var.db_class
  allocated_storage     = var.db_storage
  max_allocated_storage = var.db_max_storage
  db_name  = var.db_name
  username = var.db_user
  password = var.db_password
  db_subnet_group_name   = aws_db_subnet_group.db_subnet.name
  vpc_security_group_ids = [aws_security_group.mysql_sg.id]
  skip_final_snapshot    = true
  multi_az               = true
  tags = {
    created_by  = var.created_by
    environment = var.environment
    project     = var.project
    owner       = var.owner
    creator     = var.creator
    team        = var.team
  }
}
