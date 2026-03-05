# cognito user pool  
resource "aws_cognito_user_pool" "this" {
  name = var.user_pool_name
}

# cognito user pool client
resource "aws_cognito_user_pool_client" "this" {
  name         = var.user_pool_client_name
  user_pool_id = aws_cognito_user_pool.this.id
  generate_secret = false
  allowed_oauth_flows = ["code"]
  allowed_oauth_scopes = ["email", "openid", "profile"]
  callback_urls = ["http://localhost"]
  logout_urls   = ["http://localhost"]
  explicit_auth_flows = [
    "ALLOW_USER_PASSWORD_AUTH",
    "ALLOW_REFRESH_TOKEN_AUTH",
    "ALLOW_USER_SRP_AUTH"
  ]
  supported_identity_providers = ["COGNITO"]
}

# Test user resources for authentication in the multi-region deployment.
resource "aws_cognito_user" "test_user" {
  user_pool_id = aws_cognito_user_pool.this.id
  username     = var.email
  attributes = {
    email          = var.email
    email_verified = true
  }
  temporary_password = "TempPassword123!"
  force_alias_creation = false
  message_action = "SUPPRESS"
}
