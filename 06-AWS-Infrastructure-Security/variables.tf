variable "aws_region" {
  description = "AWS region for the coordination table."
  type        = string
  default     = "ap-south-1"
}

variable "table_name" {
  description = "DynamoDB coordination table name."
  type        = string
  default     = "split-brain-coordination"
}
