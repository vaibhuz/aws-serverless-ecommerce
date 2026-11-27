# 🛒 AWS Serverless E-Commerce Platform

### A Cloud-Native E-Commerce Application Built with AWS, Terraform & GitHub Actions

![AWS](https://img.shields.io/badge/AWS-Cloud-orange?logo=amazonaws)
![Terraform](https://img.shields.io/badge/IaC-Terraform-7B42BC?logo=terraform)
![Python](https://img.shields.io/badge/Backend-Python-3776AB?logo=python)
![GitHub Actions](https://img.shields.io/badge/CI-GitHub_Actions-2088FF?logo=githubactions)
![Architecture](https://img.shields.io/badge/Architecture-Serverless-success)

## 📌 Project Overview

This project demonstrates the design and deployment of a serverless e-commerce platform using Amazon Web Services (AWS).

It provides product API functionality, cloud-based storage, database management, event-driven messaging, content delivery and infrastructure automation using Terraform.

The infrastructure is managed as code, and GitHub Actions is used to validate project configurations.

## 🏗️ Architecture

The platform uses AWS managed and serverless services to reduce infrastructure management.

```mermaid
flowchart TD
    U[Customer] --> CF[Amazon CloudFront]
    W[AWS WAF] --> CF
    CF --> S3[S3 Product Image Storage]

    U --> API[API Gateway HTTP API]
    API --> L[Python AWS Lambda]
    L --> DDB[(DynamoDB)]

    EB[Amazon EventBridge] --> SQS[Amazon SQS]
    SQS --> BP[Order Processing Workflow]

    TF[Terraform] --> AWS[AWS Infrastructure]
    GH[GitHub Actions] --> TF
```

*Note: The EventBridge-to-SQS flow has been tested independently using a sample order event. The background order-processing Lambda is a planned enhancement.*

## ☁️ AWS Services Used

| AWS Service | Purpose |
|---|---|
| Amazon S3 | Product image storage |
| Amazon DynamoDB | Products, cart and orders data |
| AWS Lambda | Serverless backend API |
| API Gateway | HTTP API endpoints |
| Amazon CloudFront | Content delivery for product images |
| AWS WAF | Web application firewall |
| Amazon SQS | Order message queue |
| Amazon EventBridge | Event-driven messaging |
| IAM | Access and permissions |
| Terraform | Infrastructure as Code |
| GitHub Actions | CI validation workflow |

## ✨ Key Features

- Serverless backend using AWS Lambda and API Gateway.
- Product data management using DynamoDB.
- Separate DynamoDB tables for products, cart and orders.
- Secure product image storage using Amazon S3.
- CloudFront content delivery with Origin Access Control.
- AWS WAF managed security rules.
- EventBridge integration with SQS for order events.
- Infrastructure provisioning using Terraform.
- GitHub Actions workflow for project validation.

## 📂 Project Structure

```text
aws-serverless-ecommerce/
│
├── .github/
│   └── workflows/
│       └── terraform.yml
│
