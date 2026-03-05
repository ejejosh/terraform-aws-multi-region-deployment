output "cognito_user_pool_id" {
  description = "The ID of the Cognito User Pool."
  value = module.cognito.user_pool_id
}

output "cognito_user_pool_client_id" {
  description = "The ID of the Cognito User Pool Client."
  value = module.cognito.user_pool_client_id
}

output "api_gateway_urls" {
  description = "The URLs of the API Gateway in each region."
  value = {
    us_east_1 = module.regional_stack_us_east_1.api_url
    eu_west_1 = module.regional_stack_eu_west_1.api_url
  }
}
