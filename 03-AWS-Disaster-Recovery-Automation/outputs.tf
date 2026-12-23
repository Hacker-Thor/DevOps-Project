output "backup_bucket_name" {
  value = aws_s3_bucket.backup.id
}

output "backup_vault_arn" {
  value = aws_backup_vault.main.arn
}

output "backup_plan_id" {
  value = aws_backup_plan.daily.id
}
