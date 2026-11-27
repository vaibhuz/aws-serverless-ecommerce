# Architecture flow

Customer browser -> API Gateway -> AWS Lambda -> DynamoDB

S3 stores product images. Terraform provisions the infrastructure.
GitHub Actions checks Python syntax and Terraform formatting/validity.
