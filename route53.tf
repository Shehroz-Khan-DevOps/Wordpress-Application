# Creating "A" record
resource "aws_route53_record" "alb_a_record" {
  zone_id    = data.aws_route53_zone.hosted_zone.zone_id
  name       = "${var.domain_name}.${data.aws_route53_zone.hosted_zone.name}"
  type       = var.record_type
  alias {
    name                   = aws_lb.ec2_alb.dns_name
    zone_id                = aws_lb.ec2_alb.zone_id
    evaluate_target_health = true
  }
}
