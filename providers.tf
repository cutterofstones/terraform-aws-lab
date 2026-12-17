# Lab only — do not commit real credentials.
# For validate/plan without AWS, see README (optional dummy config).
provider "aws" {
  region = var.aws_region

  # Uncomment for offline-ish local experiments only (not for real AWS):
  # skip_credentials_validation = true
  # skip_requesting_account_id  = true
  # skip_metadata_api_check     = true
  # access_key                  = "mock"
  # secret_key                  = "mock"
}
