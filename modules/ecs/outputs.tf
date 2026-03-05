
output "cluster_arn" {
  description = "The ARN of the ECS cluster."
  value = aws_ecs_cluster.main.arn
}

output "task_definition_arn" {
  description = "The ARN of the ECS Task Definition for the SNS publisher."
  value = aws_ecs_task_definition.sns_publisher.arn
}
