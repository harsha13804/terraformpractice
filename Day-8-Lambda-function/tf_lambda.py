import json

def lambda_handler(event, context):

    print("Hello from AWS Lambda using Terraform!")

    return {
        "statusCode": 200,
        "body": json.dumps({
            "message": "Lambda created successfully using Terraform"
        })
    }