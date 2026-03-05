
variable "api_name" {
  description = "Name of the API Gateway."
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
