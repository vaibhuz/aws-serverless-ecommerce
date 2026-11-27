resource "aws_sqs_queue" "orders" {
  name                       = "${var.project_name}-orders-queue"
  visibility_timeout_seconds = 60
  message_retention_seconds  = 86400

  tags = {
    Project = "AWS Serverless E-Commerce"
  }
}

resource "aws_cloudwatch_event_bus" "ecommerce" {
  name = "${var.project_name}-event-bus"
}

resource "aws_cloudwatch_event_rule" "order_created" {
  name           = "${var.project_name}-order-created"
  event_bus_name = aws_cloudwatch_event_bus.ecommerce.name

  event_pattern = jsonencode({
    source      = ["ecommerce.orders"]
    detail-type = ["OrderCreated"]
  })
}

resource "aws_cloudwatch_event_target" "orders_sqs" {
  rule           = aws_cloudwatch_event_rule.order_created.name
  event_bus_name = aws_cloudwatch_event_bus.ecommerce.name
  target_id      = "SendOrderToSQS"
  arn            = aws_sqs_queue.orders.arn
}

resource "aws_sqs_queue_policy" "events" {
  queue_url = aws_sqs_queue.orders.id

  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [{
      Effect = "Allow"
      Principal = {
        Service = "events.amazonaws.com"
      }
      Action   = "sqs:SendMessage"
      Resource = aws_sqs_queue.orders.arn
      Condition = {
        ArnEquals = {
          "aws:SourceArn" = aws_cloudwatch_event_rule.order_created.arn
        }
      }
    }]
  })
}

output "orders_queue_url" {
  value = aws_sqs_queue.orders.url
}

output "event_bus_name" {
  value = aws_cloudwatch_event_bus.ecommerce.name
}
