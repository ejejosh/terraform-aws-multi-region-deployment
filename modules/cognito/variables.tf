
variable "user_pool_name" {
  description = "Name for the Cognito user pool."
  type        = string
  default     = "my-user-pool"
}

variable "user_pool_client_name" {
  description = "Name for the Cognito user pool client."
  type        = string
  default     = "my-user-pool-client"
}

# Test user email variable for Cognito user pool and SNS payloads and region variable for Cognito pool.

variable "region" {
  description = "Region for Cognito pool."
  type        = string
}

variable "email" {
  description = "Test user email."
  type        = string
}
