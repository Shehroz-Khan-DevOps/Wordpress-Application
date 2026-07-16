# Fetch the specific from aws console
data "aws_ami" "amazon_linux_ami" {
  most_recent = true
  filter {
    name   = "name"
    values = ["amzn2-ami-hvm-*-x86_64-gp2"]
  }
  owners = ["amazon"]
}

data "template_file" "my_script" {
  template = file("userdata.sh")
  vars = {
    username   = var.db_user
    password   = var.db_password
    db_name    = var.db_name
    db-address = aws_db_instance.wordpress.address
  }
}

data "aws_route53_zone" "hosted_zone" {
  name = var.route53_zone # Specify the domain name of the hosted zone you want to fetch
}
