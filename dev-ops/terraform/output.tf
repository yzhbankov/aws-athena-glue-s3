output "api_gateway_base_url" {
  value = "https://${aws_api_gateway_rest_api.users-api.id}.execute-api.${var.AWS_REGION}.amazonaws.com/prod"
}

output "aws_region" {
  value = var.AWS_REGION
}
