# VPC and Subnets
module "vpc" {
  source            = "../vpc"
  cidr_block        = var.vpc_cidr_block
  subnet_cidr_block = var.subnet_cidr_block
}

# DynamoDB Table
module "dynamodb" {
  source     = "../dynamodb"
  table_name = var.dynamodb_table_name
}

# ECS Cluster and Task Definition
module "ecs" {
  source                = "../ecs"
  cluster_name          = var.ecs_cluster_name
  task_family           = var.ecs_task_family
  cpu                   = "256"
  memory                = "512"
  execution_role_arn    = var.ecs_execution_role_arn
  task_role_arn         = var.ecs_task_role_arn
  container_definitions = var.container_definitions
}

# API Gateway
module "apigateway" {
  source            = "../apigateway"
  api_name          = var.api_gateway_name
  cognito_client_id = var.cognito_client_id
  cognito_issuer    = var.cognito_issuer
}

# API Gateway Integrations
resource "aws_apigatewayv2_integration" "greet" {
  api_id             = module.apigateway.api_id
  integration_type   = "AWS_PROXY"
  integration_uri    = aws_lambda_function.greeter.invoke_arn
  integration_method = "POST"
  payload_format_version = "2.0"
}

# API Gateway Integrations
resource "aws_apigatewayv2_integration" "dispatch" {
  api_id             = module.apigateway.api_id
  integration_type   = "AWS_PROXY"
  integration_uri    = aws_lambda_function.dispatcher.invoke_arn
  integration_method = "POST"
  payload_format_version = "2.0"
}

# API Gateway Routes
resource "aws_apigatewayv2_route" "greet" {
  api_id    = module.apigateway.api_id
  route_key = "POST /greet"
  target    = "integrations/${aws_apigatewayv2_integration.greet.id}"
  authorizer_id = module.apigateway.authorizer_id
  authorization_type = "JWT"
}

# API Gateway Routes
resource "aws_apigatewayv2_route" "dispatch" {
  api_id    = module.apigateway.api_id
  route_key = "POST /dispatch"
  target    = "integrations/${aws_apigatewayv2_integration.dispatch.id}"
  authorizer_id = module.apigateway.authorizer_id
  authorization_type = "JWT"
}

# Lambda Functions - greeter
resource "aws_lambda_function" "greeter" {
  function_name = var.greeter_lambda_name
  handler       = "greeter.lambda_handler"
  runtime       = "python3.11"
  role          = var.lambda_greeter_role_arn
  filename      = var.greeter_lambda_zip
  source_code_hash = filebase64sha256(var.greeter_lambda_zip)

  tracing_config {
    mode = "Active"
  }

  environment {
    variables = {
      DYNAMODB_TABLE = module.dynamodb.table_name
      REGION         = var.region
      EMAIL          = var.email
      REPO_URL       = var.repo_url
      SNS_TOPIC_ARN  = var.sns_topic_arn
    }
  }
}

# Lambda Functions - dispatcher
resource "aws_lambda_function" "dispatcher" {
  function_name = var.dispatcher_lambda_name
  handler       = "dispatcher.lambda_handler"
  runtime       = "python3.11"
  role          = var.lambda_dispatcher_role_arn
  filename      = var.dispatcher_lambda_zip
  source_code_hash = filebase64sha256(var.dispatcher_lambda_zip)

  tracing_config {
    mode = "Active"
  }

  environment {
    variables = {
      CLUSTER_ARN         = module.ecs.cluster_arn
      TASK_DEFINITION_ARN = module.ecs.task_definition_arn
      SUBNET_ID           = module.vpc.public_subnet_id
      REGION              = var.region
      EMAIL               = var.email
      REPO_URL            = var.repo_url
    }
  }
}

# Lambda Permissions - greeter
resource "aws_lambda_permission" "allow_apigw_greeter" {
  statement_id  = "AllowAPIGatewayInvokeGreeter"
  action        = "lambda:InvokeFunction"
  function_name = aws_lambda_function.greeter.function_name
  principal     = "apigateway.amazonaws.com"
  source_arn    = "${module.apigateway.api_execution_arn}/*/*"
}

# Lambda Permissions - dispatcher
resource "aws_lambda_permission" "allow_apigw_dispatcher" {
  statement_id  = "AllowAPIGatewayInvokeDispatcher"
  action        = "lambda:InvokeFunction"
  function_name = aws_lambda_function.dispatcher.function_name
  principal     = "apigateway.amazonaws.com"
  source_arn    = "${module.apigateway.api_execution_arn}/*/*"
}

# CloudWatch Log Groups for Lambda functions - greeter
resource "aws_cloudwatch_log_group" "greeter_logs" {
  name              = "/aws/lambda/${aws_lambda_function.greeter.function_name}"
  retention_in_days = 14
}

# CloudWatch Log Groups for Lambda functions - dispatcher
resource "aws_cloudwatch_log_group" "dispatcher_logs" {
  name              = "/aws/lambda/${aws_lambda_function.dispatcher.function_name}"
  retention_in_days = 14
}

# CloudWatch Log Group for ECS tasks
resource "aws_cloudwatch_log_group" "ecs_logs" {
  name              = var.ecs_log_group
  retention_in_days = 14
}

