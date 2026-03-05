
# outputs to expose the ARNs for Lambda IAM roles to be used by Lambda resources in the root module.

output "lambda_greeter_role_arn" {
  description = "The ARN of the Lambda greeter role."
  value = aws_iam_role.lambda_greeter.arn
}

output "lambda_dispatcher_role_arn" {
  description = "The ARN of the Lambda dispatcher role."
  value = aws_iam_role.lambda_dispatcher.arn
}

output "ecs_execution_role_arn" {
  description = "The ARN of the ECS execution role."
  value = aws_iam_role.ecs_execution_role.arn
}

output "ecs_task_role_arn" {
  description = "The ARN of the ECS task role."
  value = aws_iam_role.ecs_task_role.arn
}
