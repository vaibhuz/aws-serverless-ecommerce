output "s3_bucket_name" {
  value = aws_s3_bucket.product_images.bucket
}

output "s3_bucket_arn" {
  value = aws_s3_bucket.product_images.arn
}

output "dynamodb_products_table" {
  value = aws_dynamodb_table.products.name
}

output "dynamodb_cart_table" {
  value = aws_dynamodb_table.cart.name
}

output "dynamodb_orders_table" {
  value = aws_dynamodb_table.orders.name
}

output "lambda_function_name" {
  value = aws_lambda_function.api.function_name
}

output "api_endpoint" {
  value = aws_apigatewayv2_api.api.api_endpoint
}
