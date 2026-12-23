resource "aws_dynamodb_table" "coordination" {
  name         = var.table_name
  billing_mode = "PAY_PER_REQUEST"

  hash_key  = "entity_id"
  range_key = "fencing_token"

  attribute {
    name = "entity_id"
    type = "S"
  }

  attribute {
    name = "fencing_token"
    type = "N"
  }

  point_in_time_recovery {
    enabled = true
  }

  server_side_encryption {
    enabled = true
  }

  stream_enabled   = true
  stream_view_type = "NEW_AND_OLD_IMAGES"

  tags = {
    Name        = var.table_name
    Project     = "Split-Brain-Recovery"
    Environment = "Learning"
  }
}