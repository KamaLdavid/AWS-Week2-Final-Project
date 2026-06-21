import json
import boto3
import uuid
from datetime import datetime

dynamodb = boto3.resource('dynamodb')
table = dynamodb.Table('week2-notes-table')

def lambda_handler(event, context):
    print(json.dumps(event))
    http_method = (
        event.get('httpMethod')
        or event.get('requestContext', {}).get('http', {}).get('method')
    )

    if http_method == 'POST':
        body = json.loads(event.get('body', '{}'))
        note_id = str(uuid.uuid4())
        table.put_item(
            Item={
                'id': note_id,
                'title': body['title'],
                'content': body['content'],
                'created_at': str(datetime.now())
            }
        )
        return {
            'statusCode': 200,
            'headers': {'Content-Type': 'application/json'},
            'body': json.dumps({
                'message': 'Note created successfully!',
                'id': note_id
            })
        }

    elif http_method == 'GET':
        response = table.scan()
        return {
            'statusCode': 200,
            'headers': {'Content-Type': 'application/json'},
            'body': json.dumps({
                'notes': response['Items'],
                'count': len(response['Items'])
            })
        }

    return {
        'statusCode': 400,
        'body': json.dumps({'message': 'Unsupported method'})
    }
