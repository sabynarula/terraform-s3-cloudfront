

# # Create S3 bucket
# resource "aws_s3_bucket" "website" {
#   bucket = "my-portfolio-site-bucket-saby-2025"
# }

# # Disable Block Public Access so policy works
# resource "aws_s3_bucket_public_access_block" "website" {
#   bucket = aws_s3_bucket.website.id

#   block_public_acls       = false
#   block_public_policy     = false
#   ignore_public_acls      = false
#   restrict_public_buckets = false
# }

# # Bucket policy for public read access
# resource "aws_s3_bucket_policy" "bucket_policy" {
#   bucket = aws_s3_bucket.website.id

#   policy = jsonencode({
#     Version = "2012-10-17"
#     Statement = [
#       {
#         Effect    = "Allow"
#         Principal = "*"
#         Action    = "s3:GetObject"
#         Resource  = "${aws_s3_bucket.website.arn}/*"
#       }
#     ]
#   })
# }


