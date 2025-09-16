variable "aws_region" {
  description = "AWS region where resources will be created"
  type        = string
  default     = "ap-south-1"
}

variable "bucket_name" {
  description = "Bucket"
  type        = string
}

variable "environment" {
  description = "Dev"
  type        = string
}
