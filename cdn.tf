
module "portfolio_site" {
  source      = "./modules/cd"
  bucket_name = "portfolio-demo-saby1git status"   # must be globally unique
  aws_region  = "us-east-1"
}

output "website_url" {
  value = module.portfolio_site.cloudfront_url
}



  