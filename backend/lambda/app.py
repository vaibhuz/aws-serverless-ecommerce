import json
import os
import uuid
from decimal import Decimal
from datetime import datetime, timezone

import boto3

dynamodb = boto3.resource("dynamodb")

TABLES = {
    "products": os.environ["PRODUCTS_TABLE"],
    "cart": os.environ["CART_TABLE"],
    "orders": os.environ["ORDERS_TABLE"],
}

CORS_HEADERS = {
    "Content-Type": "application/json",
    "Access-Control-Allow-Origin": "*",
    "Access-Control-Allow-Methods": "GET,POST,PUT,DELETE,OPTIONS",
    "Access-Control-Allow-Headers": "Content-Type,Authorization",
}


def decimal_default(value):
    if isinstance(value, Decimal):
        if value % 1 == 0:
            return int(value)
        return float(value)
    raise TypeError(f"Cannot serialize {type(value)}")


def response(status, body):
    return {
        "statusCode": status,
        "headers": CORS_HEADERS,
        "body": json.dumps(body, default=decimal_default),
    }


def handler(event, context):
    method = event.get("requestContext", {}).get("http", {}).get("method", "GET")

    if method == "OPTIONS":
        return {
            "statusCode": 204,
            "headers": CORS_HEADERS,
            "body": "",
        }

    path = event.get("rawPath", "/").strip("/")
    parts = path.split("/") if path else []

    if not parts or parts[0] not in TABLES:
        return response(200, {
            "message": "AWS Serverless E-Commerce API",
            "endpoints": ["/products", "/cart", "/orders"]
        })

    table = dynamodb.Table(TABLES[parts[0]])

    if method == "GET":
        result = table.scan()
        return response(200, result.get("Items", []))

    if method == "POST":
        try:
            body = json.loads(event.get("body") or "{}")
        except json.JSONDecodeError:
            return response(400, {"error": "Invalid JSON"})

        if not isinstance(body, dict):
            return response(400, {"error": "Request body must be a JSON object"})

        body["id"] = str(uuid.uuid4())
        body["created_at"] = datetime.now(timezone.utc).isoformat()
        table.put_item(Item=body)
        return response(201, {"message": "Created successfully", "item": body})

    return response(405, {"error": "Method not allowed"})
