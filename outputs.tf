# print the url of application load balancer
output "alb_url" {
  description = "public url"
  value       = aws_lb.ec2_alb.dns_name
}
