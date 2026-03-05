# AWS Multi-Region Serverless and Container Deployment Architecture

This repository provisions a multi-region AWS architecture using Terraform.
The system deploys regional serverless and container workloads in:

-   us-east-1
-   eu-west-1

Authentication is centralized using Amazon Cognito in us-east-1, while
compute and data services are regionally isolated for resilience and
latency optimization.

------------------------------------------------------------------------

# Architecture Overview

## Global Authentication (Centralized)
Amazon Cognito (us-east-1)
-   User Pool
-   App Client
-   Test user (created automatically)
-   JWT-based authorization for API Gateway

------------------------------------------------------------------------

## Regional Stack (Deployed Per Region)
Each region provisions:
-   AWS Lambda
    -   greeter (writes to DynamoDB + publishes to SNS)
    -   dispatcher (runs ECS Fargate task)
-   Amazon API Gateway
    -   JWT authorizer (Cognito)
    -   /greet endpoint
    -   /dispatch endpoint
-   Amazon DynamoDB (regional table)
-   Amazon ECS (Fargate)
-   Amazon VPC (public subnet)
-   AWS X-Ray (tracing enabled)

------------------------------------------------------------------------

## Cross-Region Behavior

-   Cognito exists only in us-east-1
-   SNS topic exists in us-east-1
-   Each regional greeter Lambda publishes to the central SNS topic
-   Each regional dispatcher runs ECS in its own region
-   IAM policies configured to permit required actions across regions 

------------------------------------------------------------------------

# High-Level Flow

1.  User authenticates with Cognito
2.  Client receives JWT
3.  API Gateway validates JWT
4.  /greet
    -   Writes to regional DynamoDB
    -   Publishes verification payload to SNS (us-east-1)
5.  /dispatch
    -   Launches regional ECS Fargate task

------------------------------------------------------------------------

# Repository Structure
.
├── README.md
├── backend.tf
├── lambda
│   ├── dispatcher.py
│   └── greeter.py
├── main.tf
├── modules
│   ├── apigateway
│   │   ├── main.tf
│   │   ├── outputs.tf
│   │   └── variables.tf
│   ├── cognito
│   │   ├── main.tf
│   │   ├── outputs.tf
│   │   ├── provider.tf
│   │   └── variables.tf
│   ├── dynamodb
│   │   ├── main.tf
│   │   ├── outputs.tf
│   │   └── variables.tf
│   ├── ecs
│   │   ├── main.tf
│   │   ├── outputs.tf
│   │   └── variables.tf
│   ├── iam
│   │   ├── data.tf
│   │   ├── main.tf
│   │   ├── outputs.tf
│   │   └── variables.tf
│   ├── regional-stack
│   │   ├── main.tf
│   │   ├── outputs.tf
│   │   ├── providers.tf
│   │   └── variables.tf
│   └── vpc
│       ├── data.tf
│       ├── main.tf
│       ├── outputs.tf
│       └── variables.tf
├── outputs.tf
├── providers.tf
├── requirements.txt
├── terraform.tfvars
├── test
│   └── test_deployment.py
└── variables.tf


------------------------------------------------------------------------

# Deployment Instructions

## Prerequisites

-   Terraform ≥ 1.5
-   AWS CLI configured
-   Python 3.10+
-   pip

------------------------------------------------------------------------

## 1. Configure AWS Credentials

aws configure

For CI/CD, GitHub Actions uses OIDC with role assumption.

------------------------------------------------------------------------

## 2. Configure Remote Backend

State is stored in Amazon S3 locked with DynamoDB

Create them manually before deployment:

S3 bucket:
```
aws s3api create-bucket --bucket my-terraform-state-bucket-unique
--region us-east-1
```
DynamoDB table:
```
aws dynamodb create-table --table-name my-terraform-lock-table
--attribute-definitions AttributeName=LockID,AttributeType=S
--key-schema AttributeName=LockID,KeyType=HASH --billing-mode
PAY_PER_REQUEST --region us-east-1
```

Update backend.tf accordingly.

------------------------------------------------------------------------

## 3. Configure Resource Names

All resource names must be defined in terraform.tfvars.

There are no default names in modules.

------------------------------------------------------------------------

## 4. Deploy Infrastructure

terraform init terraform plan terraform apply

### Outputs

Terraform exposes:

-   Cognito User Pool ID
-   Cognito Client ID
-   API Gateway URLs (per region)
-   DynamoDB table ARNs
-   ECS Task Definition ARNs

------------------------------------------------------------------------

## 5. Create Cognito Test User Password
```
aws cognito-idp admin-set-user-password --user-pool-id
`<COGNITO_POOL_ID>`{=html} --username <your_email_address> --password
<your_password> --permanent
```

------------------------------------------------------------------------

## 6. Run Integration Test


Export the following:
```
export COGNITO_POOL_ID=<COGNITO_POOL_ID>
export COGNITO_CLIENT_ID=<COGNITO_CLIENT_ID>
export EMAIL=<your-emain-address>
export API_URL_US_EAST_1=<API_URL_US_EAST_1>
export API_URL_EU_WEST_1=<API_URL_EU_WEST_1>
export PASSWORD=<your_password>
```

**Install Requirements:**

`pip3 install boto3 requests `

**Run Integration Test:**
From the root folderm run:

`python3 test/test_deployment.py`

**The test:** 
- Authenticates with Cognito 
- Retrieves JWT - Calls /greet and /dispatch in both regions concurrently 
- Validates region correctness 
- Prints latency metrics

------------------------------------------------------------------------

# CI/CD Pipeline

Includes:

1.  Validate (fmt + validate)
2.  Security (tfsec + checkov)
3.  Plan (OIDC role assumption)
4.  Apply (main branch only)
5.  Integration Test (main branch only)

