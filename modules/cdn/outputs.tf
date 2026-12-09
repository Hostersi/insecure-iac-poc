output "domain_name" {
  value = aws_cloudfront_distribution.this.domain_name
}

output "frontend_bucket" {
  value = aws_s3_bucket.frontend.id
}
