

terraform {
  required_providers {
    aws = {
      source = "hashicorp/aws"
    }
  }
}

# IAM roles variables


variable "greeter_role_name" {
  description = "Name for the Lambda Greeter IAM role."
  type        = string
}

variable "dispatcher_role_name" {
  description = "Name for the Lambda Dispatcher IAM role."
  type        = string
}

variable "ecs_execution_role_name" {
  description = "Name for the ECS execution IAM role."
  type        = string
  default     = "ecs_execution_role"
}

variable "ecs_task_role_name" {
  description = "Name for the ECS task IAM role."
  type        = string
  default     = "ecs_task_role"
}

variable "dynamodb_table_arn" {
  description = "ARN of the DynamoDB table for Lambda Greeter policy."
  type        = string
}

variable "ecs_task_definition_arn" {
  description = "ARN of the ECS Task Definition for Lambda Dispatcher policy."
  type        = string
}

variable "sns_topic_arn" {
  description = "ARN of the SNS topic for Lambda and ECS policies."
  type        = string
}

variable "lambda_greeter_policy_name" {
  description = "Name for the Lambda Greeter policy."
  type        = string
  default     = "lambda_greeter_policy"
}

variable "lambda_greeter_policy_description" {
  description = "Description for the Lambda Greeter policy."
  type        = string
  default     = "Policy for the Greeter Lambda function"
}

variable "lambda_dispatcher_policy_name" {
  description = "Name for the Lambda Dispatcher policy."
  type        = string
  default     = "lambda_dispatcher_policy"
}

variable "lambda_dispatcher_policy_description" {
  description = "Description for the Lambda Dispatcher policy."
  type        = string
  default     = "Policy for the Dispatcher Lambda function"
}

variable "ecs_task_policy_name" {
  description = "Name for the ECS task policy."
  type        = string
  default     = "ecs_task_policy"
}

variable "ecs_task_policy_description" {
  description = "Description for the ECS task policy."
  type        = string
  default     = "Policy for the ECS task"
}

variable "ecs_execution_managed_policy_arn" {
  description = "ARN of the managed policy to attach to the ECS execution role."
  type        = string
  default     = "arn:aws:iam::aws:policy/service-role/AmazonECSTaskExecutionRolePolicy"
}
