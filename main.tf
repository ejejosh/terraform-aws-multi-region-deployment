# Cognito user pool (us-east-1)
module "cognito" {
  source    = "./modules/cognito"
  providers = { aws = aws.us_east_1 }
    region    = "us-east-1"
    email     = var.email
    user_pool_name        = var.user_pool_name
    user_pool_client_name = var.user_pool_client_name
}

# IAM roles for Lambda and ECS (us-east-1)
module "iam" {
  source    = "./modules/iam"
  providers = { aws = aws.us_east_1 }
  greeter_role_name    = var.lambda_greeter_role_name
  dispatcher_role_name = var.lambda_dispatcher_role_name
  dynamodb_table_arn   = module.regional_stack_us_east_1.dynamodb_table_arn
  ecs_task_definition_arn = module.regional_stack_us_east_1.ecs_task_definition_arn
  sns_topic_arn = var.sns_topic_arn
}

# Deploy resources to us-east-1
module "regional_stack_us_east_1" {
  source                = "./modules/regional-stack"
  sns_topic_arn         = var.sns_topic_arn
  providers             = { aws = aws.us_east_1 }
  region                = "us-east-1"
  vpc_cidr_block        = var.vpc_cidr_block_us_east_1
  subnet_cidr_block     = var.subnet_cidr_block_us_east_1
    cognito_client_id     = module.cognito.user_pool_client_id
    cognito_issuer        = module.cognito.user_pool_issuer
    ecs_execution_role_arn  = module.iam.ecs_execution_role_arn
    ecs_task_role_arn       = module.iam.ecs_task_role_arn
    container_definitions   = jsonencode([
      {
        name      = "sns-publisher"
        image     = "amazon/aws-cli"
        essential = true
        entryPoint = ["/bin/sh", "-c"]
        command = [
          "aws sns publish --region us-east-1 --topic-arn ${var.sns_topic_arn} --message '{\"email\": \"${var.email}\", \"source\": \"ECS\", \"region\": \"us-east-1\", \"repo\": \"${var.repo_url}\"}'"
        ]
        logConfiguration = {
          logDriver = "awslogs"
          options = {
            awslogs-group         = var.ecs_log_group_us_east_1
            awslogs-region        = "us-east-1"
            awslogs-stream-prefix = "ecs"
          }
        }
      }
    ])
    lambda_greeter_role_arn    = module.iam.lambda_greeter_role_arn
    lambda_dispatcher_role_arn = module.iam.lambda_dispatcher_role_arn
    greeter_lambda_zip         = "${path.module}/lambda/greeter.zip"
    dispatcher_lambda_zip      = "${path.module}/lambda/dispatcher.zip"
    email                     = var.email
    repo_url                  = var.repo_url
    dynamodb_table_name       = var.dynamodb_table_name_us_east_1
    ecs_cluster_name          = var.ecs_cluster_name_us_east_1
    ecs_task_family           = var.ecs_task_family_us_east_1
    api_gateway_name          = var.api_gateway_name_us_east_1
    greeter_lambda_name       = var.greeter_lambda_name_us_east_1
    dispatcher_lambda_name    = var.dispatcher_lambda_name_us_east_1
    ecs_log_group             = var.ecs_log_group_us_east_1
}

# Deploy resources to eu-west-1
module "regional_stack_eu_west_1" {
  source                = "./modules/regional-stack"
  sns_topic_arn         = var.sns_topic_arn
  providers             = { aws = aws.eu_west_1 }
  region                = "eu-west-1"
  vpc_cidr_block        = var.vpc_cidr_block_eu_west_1
  subnet_cidr_block     = var.subnet_cidr_block_eu_west_1
    cognito_client_id     = module.cognito.user_pool_client_id
    cognito_issuer        = module.cognito.user_pool_issuer
    ecs_execution_role_arn  = module.iam.ecs_execution_role_arn
    ecs_task_role_arn       = module.iam.ecs_task_role_arn
    container_definitions   = jsonencode([
      {
        name      = "sns-publisher"
        image     = "amazon/aws-cli"
        essential = true
        entryPoint = ["/bin/sh", "-c"]
        command = [
          "aws sns publish --region us-east-1 --topic-arn ${var.sns_topic_arn} --message '{\"email\": \"${var.email}\", \"source\": \"ECS\", \"region\": \"eu-west-1\", \"repo\": \"${var.repo_url}\"}'"
        ]
        logConfiguration = {
          logDriver = "awslogs"
          options = {
            awslogs-group         = var.ecs_log_group_eu_west_1
            awslogs-region        = "eu-west-1"
            awslogs-stream-prefix = "ecs"
          }
        }
      }
    ])
    lambda_greeter_role_arn    = module.iam.lambda_greeter_role_arn
    lambda_dispatcher_role_arn = module.iam.lambda_dispatcher_role_arn
    greeter_lambda_zip         = "${path.module}/lambda/greeter.zip"
    dispatcher_lambda_zip      = "${path.module}/lambda/dispatcher.zip"
    email                     = var.email
    repo_url                  = var.repo_url
    dynamodb_table_name       = var.dynamodb_table_name_eu_west_1
    ecs_cluster_name          = var.ecs_cluster_name_eu_west_1
    ecs_task_family           = var.ecs_task_family_eu_west_1
    api_gateway_name          = var.api_gateway_name_eu_west_1
    greeter_lambda_name       = var.greeter_lambda_name_eu_west_1
    dispatcher_lambda_name    = var.dispatcher_lambda_name_eu_west_1
    ecs_log_group             = var.ecs_log_group_eu_west_1
}
