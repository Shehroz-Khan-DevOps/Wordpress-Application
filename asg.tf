# Create launch template for auto-scalling group
resource "aws_launch_template" "ec2_lt" {
  name_prefix   = "wordpress-server"
  image_id      = data.aws_ami.amazon_linux_ami.id
  instance_type = var.instance_type
  key_name               = aws_key_pair.Key_Pair.key_name
  vpc_security_group_ids = [aws_security_group.ec2_security_group.id]
  user_data = base64encode(data.template_file.my_script.rendered)
  tags = {
    created_by  = var.created_by
    environment = var.environment
    project     = var.project
    owner       = var.owner
    creator     = var.creator
    team        = var.team
  }
}

# Creating auto scaling group in private subnets
resource "aws_autoscaling_group" "ec2_asg" {
  vpc_zone_identifier = [aws_subnet.private_subnet_az1.id, aws_subnet.private_subnet_az2.id]
  target_group_arns   = [aws_lb_target_group.ec2_tg.arn]
  desired_capacity    = var.asg_desired_capacity
  max_size            = var.max_size
  min_size            = var.min_size
  health_check_type   = "EC2"
  launch_template {
    id      = aws_launch_template.ec2_lt.id
    version = aws_launch_template.ec2_lt.latest_version
  }
  tag {
    key                 = "ASG-Managed"
    value               = true
    propagate_at_launch = true
  }
}

resource "aws_autoscaling_attachment" "asg_attachment" {
  autoscaling_group_name = aws_autoscaling_group.ec2_asg.id
  lb_target_group_arn    = aws_lb_target_group.ec2_tg.arn
}