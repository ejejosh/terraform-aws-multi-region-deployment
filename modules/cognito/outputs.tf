# Outputs for the Cognito user pool and client ID to be used in other modules.

output "user_pool_issuer" {
  description = "The issuer URL for the Cognito User Pool, used for API Gateway authorizer configuration."
  value = "https://cognito-idp.${aws_cognito_user_pool.this.region}.amazonaws.com/${aws_cognito_user_pool.this.id}"
}

output "user_pool_id" {
  description = "The ID of the Cognito User Pool."
  value = aws_cognito_user_pool.this.id
}

output "user_pool_client_id" {
  description = "The ID of the Cognito User Pool Client."
  value = aws_cognito_user_pool_client.this.id
}
