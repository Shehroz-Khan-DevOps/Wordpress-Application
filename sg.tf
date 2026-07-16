# create security group for load balancer
resource "aws_security_group" "alb_security_group" {
  name        = "alb-sg"
  description = "ALB Security Group"
  vpc_id      = aws_vpc.vpc.id
  dynamic "ingress" {
    for_each = var.ports
    iterator = port
    content {
      description = "HTTPS from Internet"
      from_port   = port.value
      to_port     = port.value
      protocol    = var.igress_protocol
      cidr_blocks = [var.all_cidr]
    }
  }
  egress {
    from_port   = var.eg_port
    to_port     = var.eg_port
    protocol    = var.egress_protocol
    cidr_blocks = [var.all_cidr]
  }
  tags = {
    Name = "alb-sg"
    created_by  = var.created_by
    environment = var.environment
    project     = var.project
    owner       = var.owner
    creator     = var.creator
    team        = var.team
  }
}

# Creating security group for ec2 instances
resource "aws_security_group" "ec2_security_group" {
  name        = "ec2-sg"
  description = "ASG Security Group"
  vpc_id      = aws_vpc.vpc.id
  dynamic "ingress" {
    for_each = var.ports
    iterator = port
    content {
      description     = "requests from ALB"
      from_port       = port.value
      to_port         = port.value
      protocol        = var.igress_protocol
      security_groups = [aws_security_group.alb_security_group.id]
    }
  }
  egress {
    from_port   = var.eg_port
    to_port     = var.eg_port
    protocol    = var.egress_protocol
    cidr_blocks = [var.all_cidr]
  }
  tags = {
    Name = "ec2-sg"
    created_by  = var.created_by
    environment = var.environment
    project     = var.project
    owner       = var.owner
    creator     = var.creator
    team        = var.team
  }
}

# Creating security group for MySQL, this will allow access only from the instances having the security group created above.
resource "aws_security_group" "mysql_sg" {
  name        = "mysql_sg"
  description = "MySQL Access only from the Webserver Instances!"
  vpc_id      = aws_vpc.vpc.id
  ingress {
    description = "MySQL Access Ports"
    from_port   = var.mysql_iport
    to_port     = var.mysql_iport
    protocol    = var.igress_protocol
    cidr_blocks = [var.vpc_cidr_block]
  }
  egress {
    description = "output from MySQL"
    from_port   = var.eg_port
    to_port     = var.eg_port
    protocol    = var.egress_protocol
    cidr_blocks = [var.all_cidr]
  }
  tags = {
    created_by  = var.created_by
    environment = var.environment
    project     = var.project
    owner       = var.owner
    creator     = var.creator
    team        = var.team
  }
}
