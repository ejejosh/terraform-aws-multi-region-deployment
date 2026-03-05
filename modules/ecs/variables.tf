
variable "cluster_name" {
  description = "Name of the ECS cluster."
  type        = string
}

variable "task_family" {
  description = "Family name for the ECS task definition."
  type        = string
}

variable "cpu" {
  description = "CPU units for the ECS task."
  type        = string
}

variable "memory" {
  description = "Memory for the ECS task."
  type        = string
}

variable "execution_role_arn" {
  description = "IAM role ARN for ECS task execution."
  type        = string
}

variable "task_role_arn" {
  description = "IAM role ARN for ECS task."
  type        = string
}

variable "container_definitions" {
  description = "Container definitions JSON for the ECS task."
  type        = string
}
