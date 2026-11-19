output "s3_bucket_name" {
  description = "Name of the private S3 bucket"
  value       = aws_s3_bucket.website.id
}

output "s3_bucket_arn" {
  description = "ARN of the private S3 bucket"
  value       = aws_s3_bucket.website.arn
}

output "s3_bucket_region" {
  description = "AWS region of the bucket"
  value       = aws_s3_bucket.website.region
}

# ==========================================
# PHASE 3 OUTPUTS
# ==========================================

output "cloudfront_distribution_id" {
  description = "CloudFront distribution ID"
  value       = aws_cloudfront_distribution.website.id
}

output "cloudfront_domain_name" {
  description = "Public CloudFront website URL"
  value       = aws_cloudfront_distribution.website.domain_name
}

output "cloudfront_hosted_zone_id" {
  description = "CloudFront hosted zone ID"
  value       = aws_cloudfront_distribution.website.hosted_zone_id
}

