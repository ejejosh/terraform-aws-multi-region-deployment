
# Lambda function to dispatch an ECS Fargate task in the current region

import os
import boto3
import json

def lambda_handler(event, context):
    region = os.environ["REGION"]

    ecs = boto3.client("ecs", region_name=region)

    try:
        response = ecs.run_task(
            cluster=os.environ["CLUSTER_ARN"],
            taskDefinition=os.environ["TASK_DEFINITION_ARN"],
            launchType="FARGATE",
            startedBy="lambda-dispatcher",
            networkConfiguration={
                "awsvpcConfiguration": {
                    "subnets": [os.environ["SUBNET_ID"]],
                    "assignPublicIp": "ENABLED"
                }
            }
        )

        return {
            "statusCode": 200,
            "body": json.dumps({
                "region": region,
                "taskArn": response["tasks"][0]["taskArn"] if response["tasks"] else None
            })
        }

    except Exception as e:
        return {
            "statusCode": 500,
            "body": json.dumps({
                "region": region,
                "error": str(e)
            })
        }