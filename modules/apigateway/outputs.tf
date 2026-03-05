output "api_id" {
  value = aws_apigatewayv2_api.http_api.id
  description = "ID of the API Gateway."
}

output "api_endpoint" {
  value = aws_apigatewayv2_api.http_api.api_endpoint
  description = "Endpoint for the API Gateway."
}

output "authorizer_id" {
  value = aws_apigatewayv2_authorizer.cognito.id
  description = "ID of the Cognito authorizer for API Gateway."
}

output "api_execution_arn" {
  value       = aws_apigatewayv2_api.http_api.execution_arn
   description = "Execution ARN for the API Gateway."
}
