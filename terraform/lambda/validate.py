import json

def lambda_handler(event, context):
    print(f"Received event: {json.dumps(event)}")
    
    # Імітація валідації
    source = event.get('source', 'unknown')
    print(f"Validating data from source: {source}")
    
    return {
        'statusCode': 200,
        'body': json.dumps('Validation successful'),
        'input_data': event
    }
