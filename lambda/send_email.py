import boto3
import os

ses = boto3.client("ses")

def lambda_handler(event, context):
    sender = os.environ["SENDER_EMAIL"]
    receiver = os.environ["RECEIVER_EMAIL"]

    subject = "Terraform State File Changed"

    body = f"""
Terraform state file was changed.

Event details:
{event}
"""

    response = ses.send_email(
        Source=sender,
        Destination={
            "ToAddresses": [receiver]
        },
        Message={
            "Subject": {
                "Data": subject
            },
            "Body": {
                "Text": {
                    "Data": body
                }
            }
        }
    )

    return {
        "statusCode": 200,
        "message": "Email sent successfully",
        "response": response
    }