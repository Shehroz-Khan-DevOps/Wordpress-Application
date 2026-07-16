# Creating Application Load Balancer
resource "aws_lb" "ec2_alb" {
  name_prefix        = "ec2-alb"
  internal           = false
  load_balancer_type = var.lb_type
  security_groups    = [aws_security_group.alb_security_group.id]
  subnets            = [aws_subnet.public_subnet_az1.id, aws_subnet.public_subnet_az2.id]
  depends_on         = [aws_autoscaling_group.ec2_asg]
  tags = {
    created_by  = var.created_by
    environment = var.environment
    project     = var.project
    owner       = var.owner
    creator     = var.creator
    team        = var.team
  }
}

resource "aws_lb_listener" "https" {
  load_balancer_arn = aws_lb.ec2_alb.arn
  port              = var.listener_port
  protocol          = var.listener_protocol
  certificate_arn   = aws_acm_certificate.ssl.arn
  default_action {
    type             = "forward"
    target_group_arn = aws_lb_target_group.ec2_tg.arn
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

resource "aws_lb_listener_certificate" "ssl_cert" {
  listener_arn    = aws_lb_listener.https.arn
  certificate_arn = aws_acm_certificate.ssl.arn
}

resource "aws_lb_listener_rule" "asg" {
  listener_arn = aws_lb_listener.https.arn
  priority     = 100
  action {
    type             = "forward"
    target_group_arn = aws_lb_target_group.ec2_tg.arn
  }
  condition {
    path_pattern {
      values = ["*"]
    }
  }
}

resource "aws_lb_target_group" "ec2_tg" {
  name       = "ec2-target-group"
  port       = var.target_group_port
  protocol   = var.target_group_protocol
  vpc_id     = aws_vpc.vpc.id
  health_check {
    path                = "/"
    matcher             = "200,301,302"
    protocol            = var.target_group_protocol # Specify the health check protocol
    port                = "traffic-port"            # Specify the port to use for health checks
    interval            = 30                        # Specify the health check interval
    timeout             = 10                        # Specify the health check timeout
    healthy_threshold   = 5                         # Specify the number of consecutive successful health checks to consider an instance healthy
    unhealthy_threshold = 5                         # Specify the number of consecutive failed health checks to consider an instance unhealthy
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
