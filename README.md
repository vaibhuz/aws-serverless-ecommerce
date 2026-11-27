# AWS Serverless E-Commerce Platform

A starter serverless e-commerce application built with AWS and Terraform.

## Architecture

- Amazon S3: Product image storage
- Amazon DynamoDB: Products, cart and orders
- AWS Lambda: Python API backend
- Amazon API Gateway: HTTP API
- IAM: Lambda execution permissions
- Terraform: Infrastructure as Code
- GitHub Actions: CI validation

## API endpoints

- GET /products
- POST /products
- GET /cart
- POST /cart
- GET /orders
- POST /orders

## Deploy

Requirements: AWS CLI credentials, Terraform, and an AWS account.

```bash
cd infrastructure
terraform init
terraform fmt
terraform validate
terraform plan
terraform apply
```

After deployment, copy the `api_endpoint` output into the frontend API URL field.

## Cleanup

Use `terraform destroy` only when you intentionally want to remove the deployed infrastructure. Back up any data you need first.
