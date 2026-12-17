module "lab_bucket" {
  source = "./modules/s3_bucket"

  bucket_name = "${var.project_name}-${var.environment}-logs"
  environment = var.environment
}
