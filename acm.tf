# Create Certificate
resource "aws_acm_certificate" "ssl" {
  domain_name       = "${var.domain_name}.${data.aws_route53_zone.hosted_zone.name}"
  validation_method = var.validation_method
  tags = {
    created_by  = var.created_by
    environment = var.environment
    project     = var.project
    owner       = var.owner
    creator     = var.creator
    team = var.team
  }
}

# Create AWS Route 53 Certificate Validation Record in the Main Zone
resource "aws_route53_record" "route53_certificate_validation" {
  for_each = {
    for dvo in aws_acm_certificate.ssl.domain_validation_options : dvo.domain_name => {
      name   = dvo.resource_record_name
      record = dvo.resource_record_value
      type   = dvo.resource_record_type
    }
  }
  allow_overwrite = true
  name            = each.value.name
  records         = [each.value.record]
  ttl             = var.live_time
  type            = each.value.type
  zone_id         = data.aws_route53_zone.hosted_zone.zone_id
}

# Create Certificate Validation
resource "aws_acm_certificate_validation" "ssl_certificate_validation" {
  certificate_arn         = aws_acm_certificate.ssl.arn
  validation_record_fqdns = [for record in aws_route53_record.route53_certificate_validation : record.fqdn]
}
