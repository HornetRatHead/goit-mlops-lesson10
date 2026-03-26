import json

def lambda_handler(event, context):
    print(f"Logging metrics for execution...")
    
    # Імітація запису метрик
    metrics = {
        "accuracy": 0.95,
        "loss": 0.05
    }
    
    return {
        'statusCode': 200,
        'results': metrics,
        'status': 'Training pipeline finished'
    }
