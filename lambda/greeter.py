import os
import json
import boto3
import uuid

def lambda_handler(event, context):
    region = os.environ["REGION"]
    table_name = os.environ["DYNAMODB_TABLE"]
    sns_topic_arn = os.environ["SNS_TOPIC_ARN"]

    ddb = boto3.resource("dynamodb", region_name=region)
    table = ddb.Table(table_name)

    item = {
        "id": str(uuid.uuid4()),
        "event": "greet",
        "region": region
    }

    try:
        table.put_item(Item=item)

        sns = boto3.client("sns", region_name="us-east-1")

        payload = {
            "email": os.environ["EMAIL"],
            "source": "Lambda",
            "region": region,
            "repo": os.environ.get("REPO_URL", "")
        }

        sns.publish(
            TopicArn=sns_topic_arn,
            Message=json.dumps(payload)
        )

        return {
            "statusCode": 200,
            "body": json.dumps({"region": region})
        }

    except Exception as e:
        return {
            "statusCode": 500,
            "body": json.dumps({
                "region": region,
                "error": str(e)
            })
        }