output "s3_website_endpoint" {
  description = "S3 Static Website URL"
  value       = aws_s3_bucket_website_configuration.website.website_endpoint
}

output "cloudfront_url" {
  description = "CloudFront Distribution URL"
  value       = aws_cloudfront_distribution.cdn.domain_name
}
