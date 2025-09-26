
resource "aws_s3_bucket" "website" {
  bucket = "portfolio-demo-saby1"
}
resource "aws_s3_bucket_public_access_block" "public_access_block" {
  bucket = aws_s3_bucket.website.id

  block_public_acls       = false
  block_public_policy     = false
  ignore_public_acls      = false
  restrict_public_buckets = false
}

resource "aws_s3_bucket_website_configuration" "website" {
  bucket = aws_s3_bucket.website.id

  index_document {
    suffix = "index.html"
  }

  error_document {
    key = "error.html"
  }
}

resource "aws_s3_bucket_policy" "public_access" {
  bucket = aws_s3_bucket.website.id

  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Effect    = "Allow"
        Principal = "*"
        Action    = "s3:GetObject"
        Resource  = "${aws_s3_bucket.website.arn}/*"
      }
    ]
  })
}

resource "aws_cloudfront_distribution" "cdn" {
  origin {
    domain_name = aws_s3_bucket.website.bucket_regional_domain_name
    origin_id   = "s3-origin"
  }

  enabled             = true
  default_root_object = "index.html"

  default_cache_behavior {
    allowed_methods  = ["GET", "HEAD"]
    cached_methods   = ["GET", "HEAD"]
    target_origin_id = "s3-origin"

 # Add this line to fix the error
  forwarded_values {
      query_string = false
      cookies {
        forward = "none"
      }
    
  }
    viewer_protocol_policy = "redirect-to-https"
  }

  viewer_certificate {
    cloudfront_default_certificate = true
  }

  # Add this block to fix the error
  restrictions {
    geo_restriction {
      restriction_type = "none"
    }
  }
}

  resource "null_resource" "upload_website_files" {
  provisioner "local-exec" {
    command = "aws s3 sync ${path.module}/websitefile s3://${aws_s3_bucket.website.bucket}"
  }

  triggers = {
    website_content_hash = filemd5("${path.module}/websitefile/index.html")
  }

  depends_on = [
    aws_s3_bucket.website,
    aws_cloudfront_distribution.cdn
  ]
}