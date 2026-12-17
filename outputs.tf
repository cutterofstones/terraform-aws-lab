output "bucket_name" {
  description = "Name of the lab S3 bucket"
  value       = module.lab_bucket.bucket_id
}

output "bucket_arn" {
  description = "ARN of the lab S3 bucket"
  value       = module.lab_bucket.bucket_arn
}
