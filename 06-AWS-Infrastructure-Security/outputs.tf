output "guardduty_detector_id" {
  value = aws_guardduty_detector.main.id
}

output "aws_account_id" {
  value = data.aws_caller_identity.current.account_id
}
