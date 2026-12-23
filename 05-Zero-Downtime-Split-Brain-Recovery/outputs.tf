output "coordination_table_name" {
  description = "Name of the DynamoDB coordination table."
  value       = aws_dynamodb_table.coordination.name
}

output "coordination_table_arn" {
  description = "ARN of the DynamoDB coordination table."
  value       = aws_dynamodb_table.coordination.arn
}

output "coordination_table_stream_arn" {
  description = "Stream ARN for coordination events."
  value       = aws_dynamodb_table.coordination.stream_arn
}