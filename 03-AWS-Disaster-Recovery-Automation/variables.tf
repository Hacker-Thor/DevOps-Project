variable "aws_region" {
  description = "AWS region for backup resources."
  type        = string
  default     = "ap-south-1"
}

variable "backup_bucket_name" {
  description = "Globally unique S3 bucket name for backups."
  type        = string
}
