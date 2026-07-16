# Environment variable values
region       = "us-east-2"

# Tagging variables values
created_by  = "Terraform"
environment = "test"
project     = "s208"
owner       = "shehroz.khan@xgrid.co"
creator     = "shehroz.khan@xgrid.co"
team        = "firebirds"

# VPC values
vpc_cidr_block          = "192.168.0.0/16"
public_subnet_az1_cidr  = "192.168.1.0/24"
public_subnet_az2_cidr  = "192.168.2.0/24"
private_subnet_az1_cidr = "192.168.3.0/24"
private_subnet_az2_cidr = "192.168.4.0/24"

# Instance values
instance_type = "t2.micro"

# Security Group values
all_cidr    = "0.0.0.0/0"
ports       = [22, 80, 443]
mysql_iport = 3306
eg_port     = 0
igress_protocol = "tcp"
egress_protocol = "-1"

# database credentials
db_identifier  = "wordpress-db"
db_engine      = "mysql"
db_class       = "db.t2.micro"
db_storage     = 20
db_max_storage = 30
db_user        = "test"
db_password    = "password"
db_name        = "wordpress"

# auto scaling group values
asg_desired_capacity = 2
max_size             = 3
min_size             = 1

# load balancer values
lb_type               = "application"
listener_port         = 443
listener_protocol     = "HTTPS"
target_group_protocol = "HTTP"
target_group_port     = 80

# Route53 values
route53_zone = "xldp.xgrid.co"
record_type  = "A"
domain_name  = "shehroz"

# ACM values
validation_method = "DNS"
live_time         = 60
