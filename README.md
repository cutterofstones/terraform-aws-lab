# terraform-aws-lab

[![CI](https://github.com/cutterofstones/terraform-aws-lab/actions/workflows/ci.yml/badge.svg)](https://github.com/cutterofstones/terraform-aws-lab/actions/workflows/ci.yml)


**Why it matters:** show safe IaC defaults (private versioned S3) and `validate` in CI — prove the module before anyone applies.

Minimal **Terraform** lab: private versioned S3 bucket module (Sydney region default).

Portfolio / learning only — not a production landing zone.

## When you’d use this

| Situation | What to run |
|-----------|-------------|
| Prove the IaC is syntactically valid (no AWS account needed) | `terraform init` then `terraform validate` |
| See what would be created before touching AWS | `terraform plan` with credentials set |
| Practice safe defaults: private bucket, block public access, versioning | read `modules/s3_bucket/` |

Same habits as real platform work: modules over copy-paste, validate before apply, least-privilege storage defaults.

## Requirements

- [Terraform](https://developer.hashicorp.com/terraform/install) `>= 1.5`
- Optional: AWS credentials only if you want a real `plan` / `apply`

### Windows note

Install Terraform, then use **PowerShell** or **cmd** in the repo folder. Commands below are the same; paths just use `\`.

## Test it (no AWS account required for validate)

```bash
cd terraform-aws-lab
terraform init
terraform validate
```

Windows PowerShell:

```powershell
cd $HOME\terraform-aws-lab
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
main.tf              # wires module
modules/s3_bucket/   # private bucket + public access block + versioning
```

## Author

cutterofstones
