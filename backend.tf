
# Backend to store terraform state in an S3 bucket and uses DynamoDB for state locking.

terraform {
  backend "s3" {
    bucket         = "my-own-terraform-state-bucket"
    key            = "my-aws-terraform/terraform.tfstate"
    region         = "us-east-1"
    dynamodb_table = "my-terraform-lock-table"
    encrypt        = true
  }
}
