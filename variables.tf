variable "ecs_execution_managed_policy_arn" {
  description = "ARN of the managed policy for ECS task execution role."
  type        = string
}

variable "ecs_execution_role_name" {
  description = "Name of the ECS execution role."
  type        = string
}

variable "ecs_task_role_name" {
  description = "Name of the ECS task role."
  type        = string
}

variable "lambda_greeter_policy_name" {
  description = "Name of the Greeter Lambda policy."
  type        = string
}

variable "lambda_greeter_policy_description" {
  description = "Description for the Greeter Lambda policy."
  type        = string
}

variable "lambda_dispatcher_policy_name" {
  description = "Name of the Dispatcher Lambda policy."
  type        = string
}

variable "lambda_dispatcher_policy_description" {
  description = "Description for the Dispatcher Lambda policy."
  type        = string
}

variable "ecs_task_policy_name" {
  description = "Name of the ECS task policy."
  type        = string
}

variable "ecs_task_policy_description" {
  description = "Description for the ECS task policy."
  type        = string
}

variable "user_pool_name" {
  description = "Name for the Cognito user pool."
  type        = string
}
variable "user_pool_client_name" {
  description = "Name for the Cognito user pool client."
  type        = string
}

variable "dynamodb_table_name_us_east_1" {
  description = "DynamoDB table name for us-east-1."
  type        = string
}
variable "dynamodb_table_name_eu_west_1" {
  description = "DynamoDB table name for eu-west-1."
  type        = string
}
variable "ecs_cluster_name_us_east_1" {
  description = "ECS cluster name for us-east-1."
  type        = string
}
variable "ecs_cluster_name_eu_west_1" {
  description = "ECS cluster name for eu-west-1."
  type        = string
}
variable "ecs_task_family_us_east_1" {
  description = "ECS task family for us-east-1."
  type        = string
}
variable "ecs_task_family_eu_west_1" {
  description = "ECS task family for eu-west-1."
  type        = string
}
variable "api_gateway_name_us_east_1" {
  description = "API Gateway name for us-east-1."
  type        = string
}
variable "api_gateway_name_eu_west_1" {
  description = "API Gateway name for eu-west-1."
  type        = string
}
variable "greeter_lambda_name_us_east_1" {
  description = "Greeter Lambda name for us-east-1."
  type        = string
}
variable "greeter_lambda_name_eu_west_1" {
  description = "Greeter Lambda name for eu-west-1."
  type        = string
}
variable "dispatcher_lambda_name_us_east_1" {
  description = "Dispatcher Lambda name for us-east-1."
  type        = string
}
variable "dispatcher_lambda_name_eu_west_1" {
  description = "Dispatcher Lambda name for eu-west-1."
  type        = string
}
# SNS Topic ARN
variable "sns_topic_arn" {
  description = "SNS Topic ARN for candidate verification."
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

variable "vpc_cidr_block_us_east_1" {
  description = "VPC CIDR block for us-east-1."
  type        = string
}

variable "subnet_cidr_block_us_east_1" {
  description = "Subnet CIDR block for us-east-1."
  type        = string
}

variable "vpc_cidr_block_eu_west_1" {
  description = "VPC CIDR block for eu-west-1."
  type        = string
}

variable "subnet_cidr_block_eu_west_1" {
  description = "Subnet CIDR block for eu-west-1."
  type        = string
}

variable "lambda_greeter_role_name" {
  description = "IAM role name for Lambda Greeter."
  type        = string
}

variable "lambda_dispatcher_role_name" {
  description = "IAM role name for Lambda Dispatcher."
  type        = string
}

variable "ecs_log_group_us_east_1" {
  description = "ECS log group name for us-east-1."
  type        = string
}

variable "ecs_log_group_eu_west_1" {
  description = "ECS log group name for eu-west-1."
  type        = string
}


