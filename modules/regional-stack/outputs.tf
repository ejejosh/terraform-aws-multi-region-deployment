output "api_url" {
  description = "The URL of the API Gateway."
  value       = module.apigateway.api_endpoint
}

output "dynamodb_table_arn" {
  description = "The ARN of the DynamoDB table."
  value       = module.dynamodb.table_arn
}

output "ecs_task_definition_arn" {
  description = "The ARN of the ECS Task Definition."
  value       = module.ecs.task_definition_arn
}

output "api_execution_arn" {
  description = "The execution ARN for the API Gateway."
  value = module.apigateway.api_execution_arn
}