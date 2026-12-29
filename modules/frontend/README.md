# Frontend Infrastructure Module

This Terraform module deploys the HR Automation frontend using:

- Amazon S3
- Amazon CloudFront
- CloudFront Origin Access Control (OAC)

## What this module creates

- A private S3 bucket for frontend files
- S3 public-access blocking
- S3 object ownership controls
- S3 server-side encryption
- A CloudFront Origin Access Control
- A CloudFront distribution with HTTPS redirection
- A bucket policy allowing CloudFront to read objects

## Inputs

| Name | Description | Default |
|---|---|---|
| `name_prefix` | Prefix used for resource names | `hr-automation` |
| `environment` | Deployment environment | `production` |
| `index_document` | Main frontend file | `index.html` |
| `error_document` | Fallback frontend file | `index.html` |
| `cloudfront_price_class` | CloudFront price class | `PriceClass_100` |
| `tags` | Tags applied to resources | `{}` |

## Outputs

| Name | Description |
|---|---|
| `frontend_bucket_name` | Name of the private S3 bucket |
| `cloudfront_distribution_id` | CloudFront distribution ID |
| `cloudfront_domain_name` | CloudFront website domain |
| `frontend_bucket_arn` | S3 bucket ARN |
| `cloudfront_oac_id` | CloudFront Origin Access Control ID |

## Security design

The S3 bucket is not publicly accessible. Users access the frontend through CloudFront. CloudFront uses Origin Access Control and signed requests to read objects from S3.

## Validation

From the repository root, run:

```bash
terraform -chdir=modules/frontend fmt
terraform -chdir=modules/frontend init -backend=false -input=false
terraform -chdir=modules/frontend validate
