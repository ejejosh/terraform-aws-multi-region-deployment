
# IAM roles for the Lambda functions

resource "aws_iam_role" "lambda_greeter" {
  name               = var.greeter_role_name
  assume_role_policy = data.aws_iam_policy_document.lambda_assume.json
}


resource "aws_iam_role" "lambda_dispatcher" {
  name               = var.dispatcher_role_name
  assume_role_policy = data.aws_iam_policy_document.lambda_assume.json
}

# IAM roles for ECS

resource "aws_iam_role" "ecs_execution_role" {
  name               = var.ecs_execution_role_name
  assume_role_policy = data.aws_iam_policy_document.ecs_task_assume.json
}


resource "aws_iam_role" "ecs_task_role" {
  name               = var.ecs_task_role_name
  assume_role_policy = data.aws_iam_policy_document.ecs_task_assume.json
}

# IAM policies for Lambda and ECS
resource "aws_iam_policy" "lambda_greeter_policy" {
  name        = var.lambda_greeter_policy_name
  description = var.lambda_greeter_policy_description

  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Action = [
          "dynamodb:PutItem"
        ]
        Effect   = "Allow"
        Resource = "*"
      },
      {
        Action = [
          "sns:Publish"
        ]
        Effect   = "Allow"
        Resource = var.sns_topic_arn
      },
      {
        Action = [
          "xray:PutTraceSegments",
          "xray:PutTelemetryRecords"
        ]
        Effect   = "Allow"
        Resource = "*"
      }
    ]
  })
}

# The dispatcher Lambda needs permissions to run ECS tasks and pass IAM roles
resource "aws_iam_policy" "lambda_dispatcher_policy" {
  name        = var.lambda_dispatcher_policy_name
  description = var.lambda_dispatcher_policy_description

  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Action = [
          "ecs:RunTask"
        ]
        Effect   = "Allow"
        Resource = "*"
      },
      {
        Action = [
          "iam:PassRole"
        ]
        Effect = "Allow"
        Resource = [
          aws_iam_role.ecs_execution_role.arn,
          aws_iam_role.ecs_task_role.arn
        ]
      },
      {
        Action = [
          "xray:PutTraceSegments",
          "xray:PutTelemetryRecords"
        ]
        Effect   = "Allow"
        Resource = "*"
      }
    ]
  })
}


resource "aws_iam_policy" "ecs_task_policy" {
  name        = var.ecs_task_policy_name
  description = var.ecs_task_policy_description
  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Action = [
          "sns:Publish",
        ]
        Effect   = "Allow"
        Resource = var.sns_topic_arn
      },
    ]
  })
}

# Attach the Greeter Lambda policy to the Greeter Lambda role
resource "aws_iam_role_policy_attachment" "lambda_greeter_attachment" {
  role       = aws_iam_role.lambda_greeter.name
  policy_arn = aws_iam_policy.lambda_greeter_policy.arn
}
#  Attach the dispatcher policy to the dispatcher Lambda role
resource "aws_iam_role_policy_attachment" "lambda_dispatcher_attachment" {
  role       = aws_iam_role.lambda_dispatcher.name
  policy_arn = aws_iam_policy.lambda_dispatcher_policy.arn
}
# Attach the ECS task policy to the ECS task role
resource "aws_iam_role_policy_attachment" "ecs_task_attachment" {
  role       = aws_iam_role.ecs_task_role.name
  policy_arn = aws_iam_policy.ecs_task_policy.arn
}
# Attach the managed policy for ECS task execution to the ECS execution role
resource "aws_iam_role_policy_attachment" "ecs_execution_attachment" {
  role       = aws_iam_role.ecs_execution_role.name
  policy_arn = var.ecs_execution_managed_policy_arn
}
# Attach AWSLambdaBasicExecutionRole for CloudWatch logging to both Lambda roles
resource "aws_iam_role_policy_attachment" "lambda_greeter_logging" {
  role       = aws_iam_role.lambda_greeter.name
  policy_arn = "arn:aws:iam::aws:policy/service-role/AWSLambdaBasicExecutionRole"
}
# Attach AWSLambdaBasicExecutionRole for CloudWatch logging to the dispatcher Lambda role
resource "aws_iam_role_policy_attachment" "lambda_dispatcher_logging" {
  role       = aws_iam_role.lambda_dispatcher.name
  policy_arn = "arn:aws:iam::aws:policy/service-role/AWSLambdaBasicExecutionRole"
}
