# Cognito resource names
user_pool_name = "my-user-pool"
user_pool_client_name = "my-user-pool-client"

## Regional resource names
# us-east-1
dynamodb_table_name_us_east_1 = "GreetingLogs-us-east-1"
ecs_cluster_name_us_east_1 = "ecs-cluster-us-east-1"
ecs_task_family_us_east_1 = "sns-publisher-us-east-1"
api_gateway_name_us_east_1 = "api-gw-us-east-1"
greeter_lambda_name_us_east_1 = "greeter-us-east-1"
dispatcher_lambda_name_us_east_1 = "dispatcher-us-east-1"
# eu-west-1
dynamodb_table_name_eu_west_1 = "GreetingLogs-eu-west-1"
ecs_cluster_name_eu_west_1 = "ecs-cluster-eu-west-1"
ecs_task_family_eu_west_1 = "sns-publisher-eu-west-1"
api_gateway_name_eu_west_1 = "api-gw-eu-west-1"
greeter_lambda_name_eu_west_1 = "greeter-eu-west-1"
dispatcher_lambda_name_eu_west_1 = "dispatcher-eu-west-1"


## Networking
# us-east-1
vpc_cidr_block_us_east_1 = "10.0.0.0/16"
subnet_cidr_block_us_east_1 = "10.0.1.0/24"
# eu-west-1
vpc_cidr_block_eu_west_1 = "10.1.0.0/16"
subnet_cidr_block_eu_west_1 = "10.1.1.0/24"

# IAM role names
lambda_greeter_role_name = "lambdaGreeterRole"
lambda_dispatcher_role_name = "lambdaDispatcherRole"

# ECS log group names
ecs_log_group_us_east_1 = "/ecs/sns-publisher-us-east-1"
ecs_log_group_eu_west_1 = "/ecs/sns-publisher-eu-west-1"


ecs_execution_managed_policy_arn = "arn:aws:iam::aws:policy/service-role/AmazonECSTaskExecutionRolePolicy"
ecs_execution_role_name = "ecsExecutionRole"
ecs_task_role_name      = "ecsTaskRole"
lambda_greeter_policy_name        = "lambdaGreeterPolicy"
lambda_greeter_policy_description = "Greeter Lambda Policy"
lambda_dispatcher_policy_name        = "lambdaDispatcherPolicy"
lambda_dispatcher_policy_description = "Dispatcher Lambda Policy"
ecs_task_policy_name        = "ecsTaskPolicy"
ecs_task_policy_description = "ECS Task Policy"


# PASS THE FOLLOWING VARIABLES WHEN YOU RUN TERRAFORM APPLY
sns_topic_arn = "" # <SNS_TOPIC_ARN>
email = "" # <YOUR_EMAIL_ADDRESS>
repo_url = "" # <YOUR_REPO_URL>

