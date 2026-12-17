# terraform-aws-lab

Minimal **Terraform** lab: private versioned S3 bucket module (Sydney region default).

Portfolio / learning only — not a production landing zone.

## Requirements

- [Terraform](https://developer.hashicorp.com/terraform/install) `>= 1.5`
- Optional: AWS credentials if you want a real `plan`/`apply`

## Test it (no AWS account required for validate)

```bash
cd terraform-aws-lab
terraform init
terraform validate
```

You should see: `Success! The configuration is valid.`

### Optional: plan against real AWS

```bash
export AWS_PROFILE=your-profile   # or set AWS_ACCESS_KEY_ID / SECRET
terraform plan
# terraform apply   # only if you intend to create a real bucket (costs pennies)
```

Bucket names are globally unique — change `project_name` if create fails.

## Layout

```
main.tf                 # wires module
modules/s3_bucket/      # private bucket + public access block + versioning
```

## Author

Matthew Gray (`cutterofstones`)
