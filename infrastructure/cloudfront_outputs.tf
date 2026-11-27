output "cloudfront_domain_name" {
  value = aws_cloudfront_distribution.images.domain_name
}

output "cloudfront_distribution_id" {
  value = aws_cloudfront_distribution.images.id
}

output "waf_arn" {
  value = aws_wafv2_web_acl.cloudfront.arn
}
