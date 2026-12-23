variable "primary_region" {
  description = "Primary AWS region."
  type        = string
  default     = "ap-south-1"
}

variable "secondary_region" {
  description = "Secondary AWS region."
  type        = string
  default     = "ap-southeast-1"
}

variable "primary_vpc_cidr" {
  description = "Non-overlapping CIDR block for the primary VPC."
  type        = string
  default     = "10.40.0.0/16"
}

variable "secondary_vpc_cidr" {
  description = "Non-overlapping CIDR block for the secondary VPC."
  type        = string
  default     = "10.41.0.0/16"
}