
variable "dynamodb_table_name" {
  description = "Name for the DynamoDB table."
  type        = string

}

variable "ecs_cluster_name" {
  description = "Name for the ECS cluster."
  type        = string

}

variable "ecs_task_family" {
  description = "Family name for the ECS task."
  type        = string

}

variable "api_gateway_name" {
  description = "Name for the API Gateway."
  type        = string

}

variable "greeter_lambda_name" {
  description = "Name for the Greeter Lambda function."
  type        = string

}

variable "dispatcher_lambda_name" {
  description = "Name for the Dispatcher Lambda function."
  type        = string

}

variable "region" {
  description = "AWS region for the deployment."
  type        = string
}

variable "vpc_cidr_block" {
  description = "CIDR block for the VPC."
  type        = string
}

variable "subnet_cidr_block" {
  description = "CIDR block for the public subnet."
  type        = string
}

variable "cognito_client_id" {
  description = "Cognito User Pool Client ID."
  type        = string
}

variable "cognito_issuer" {
  description = "Cognito issuer URL."
  type        = string
}

variable "ecs_execution_role_arn" {
  description = "IAM role ARN for ECS task execution."
  type        = string
}

variable "ecs_task_role_arn" {
  description = "IAM role ARN for ECS task."
  type        = string
}

variable "container_definitions" {
  description = "Container definitions JSON for the ECS task."
  type        = string
}

variable "lambda_greeter_role_arn" {
  description = "IAM role ARN for the Greeter Lambda function."
  type        = string
}

variable "lambda_dispatcher_role_arn" {
  description = "IAM role ARN for the Dispatcher Lambda function."
  type        = string
}

variable "greeter_lambda_zip" {
  description = "Path to the Greeter Lambda function zip file."
  type        = string
}

variable "dispatcher_lambda_zip" {
  description = "Path to the Dispatcher Lambda function zip file."
  type        = string
}

variable "email" {
  description = "Email address for test user and SNS payloads."
  type        = string
}

variable "repo_url" {
  description = "GitHub repository URL for SNS payloads."
  type        = string
}

variable "sns_topic_arn" {
  description = "ARN of the SNS topic"
  type        = string
}
variable "ecs_log_group" {
  description = "CloudWatch log group name for ECS tasks."
  type        = string
}
