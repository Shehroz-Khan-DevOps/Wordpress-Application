
# Environment vaiables
variable "region" {
  type = string
  description = "specify the region in which infrastructure will create"
}

# tagging variables
variable "created_by" {
  type = string
  description = "how will it created"
}

variable "environment" {
  type = string
  description = "environment name"
}

variable "project" {
  type = string
  description = "name of the module"
}

variable "owner" {
  type = string
  description = "email of the owner"
}

variable "creator" {
  type = string
  description = "email of the creator"
}

variable "team" {
  type = string
  description = "team name"
}

# VPC variables 
variable "vpc_cidr_block" {
  type = string
  description = "cidr block of vpc"
}

variable "public_subnet_az1_cidr" {
  type = string
  description = "cidr block for public subnet 1"
}

variable "public_subnet_az2_cidr" {
  type = string
  description = "cidr block for public subnet 2"
}

variable "private_subnet_az1_cidr" {
  type = string
  description = "cidr block for private subnet 1"
}

variable "private_subnet_az2_cidr" {
  type = string
  description = "cidr block for private subnet 2"
}

# Instance variables
variable "instance_type" {
  type = string
  description = "type of instances"
}

# Security group ports
variable "all_cidr" {
  type = string
  description = "all cidr should allow"
}

variable "ports" {
  type = list(number)
  description = "multiple ports to allow"
}

variable "mysql_iport" {
  type = number
  description = "ingress port for mysql"
}

variable "eg_port" {
  type = number
  description = "egress port"
}

variable "igress_protocol" {
  type = string
  description = "ingress protocol"
}

variable "egress_protocol" {
  type = string
  description = "egress protocol"
}

# Database Variables
variable "db_identifier" {
  type = string
  description = "database identifier"
}

variable "db_engine" {
  type = string
  description = "engine type for database"
}

variable "db_class" {
  type = string
  description = "instance class of the database"
}

variable "db_storage" {
  type = number
  description = "allocation storage to the db instance"
}

variable "db_max_storage" {
  type = number
  description = "maximum storage for the database instance"
}

variable "db_user" {
  type      = string
  sensitive = true
  description = "username of database"
}

variable "db_password" {
  type      = string
  sensitive = true
  description = "master password of the database"
}
variable "db_name" {
  type = string
  description = "name of the database"
}

# Auto Scaling Group Variables
variable "asg_desired_capacity" {
  type = number
  description = "desired number of instances"
}
variable "max_size" {
  type = number
  description = "maximum number of instances"
}
variable "min_size" {
  type = number
  description = "minimum number of instances"
}

# Load Balancer Variables
variable "lb_type" {
  type = string
  description = "type of load balancer"
}

variable "listener_port" {
  type = number
  description = "public port"
}

variable "listener_protocol" {
  type = string
  description = "protocol to listen"
}

variable "target_group_protocol" {
  type = string
  description = "protocol for target group"
}

variable "target_group_port" {
  type = number
  description = "port of target group"
}

# Route53 Variables
variable "route53_zone" {
  type = string
  description = "name of route53 hosted zone"
}

variable "record_type" {
  type = string
  description = "type of record"
}

variable "domain_name" {
  type = string
  description = "name of your domain"
}

# ACM Variables
variable "validation_method" {
  type = string
  description = "validation method"
}

variable "live_time" {
  type = number
  description = "seconds to live"
}
