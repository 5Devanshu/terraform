terraform {
  required_version = ">= 1.3.0"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
}

provider "aws" {
  region = var.aws_region
}

# -----------------------------
# Create an S3 Bucket
# -----------------------------
resource "aws_s3_bucket" "this" {
  bucket = var.bucket_name

  tags = {
    Name        = var.bucket_name
    Environment = var.environment
  }
}

# Enable versioning
resource "aws_s3_bucket_versioning" "this" {
  bucket = aws_s3_bucket.this.id

  versioning_configuration {
    status = "Enabled"
  }
}

# Enable server-side encryption
resource "aws_s3_bucket_server_side_encryption_configuration" "this" {
  bucket = aws_s3_bucket.this.id

  rule {
    apply_server_side_encryption_by_default {
      sse_algorithm = "AES256"
    }
  }
}

# -----------------------------
# IAM User for S3
# -----------------------------
resource "aws_iam_user" "s3_user" {
  name = "${var.environment}-s3-user"
  tags = {
    Environment = var.environment
  }
}

# Policy allowing full access to the specific S3 bucket
resource "aws_iam_policy" "s3_bucket_policy" {
  name        = "${var.environment}-s3-bucket-policy"
  description = "Policy granting access to ${var.bucket_name}"

  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Effect   = "Allow"
        Action   = [
          "s3:ListBucket"
        ]
        Resource = [
          aws_s3_bucket.this.arn
        ]
      },
      {
        Effect   = "Allow"
        Action   = [
          "s3:GetObject",
          "s3:PutObject",
          "s3:DeleteObject"
        ]
        Resource = [
          "${aws_s3_bucket.this.arn}/*"
        ]
      }
    ]
  })
}

# Attach policy to IAM user
resource "aws_iam_user_policy_attachment" "s3_user_attach" {
  user       = aws_iam_user.s3_user.name
  policy_arn = aws_iam_policy.s3_bucket_policy.arn
}

# Create IAM Access Keys (useful for programmatic access)
resource "aws_iam_access_key" "s3_user_key" {
  user = aws_iam_user.s3_user.name
}

# -----------------------------
# Outputs
# -----------------------------
output "bucket_name" {
  value = aws_s3_bucket.this.bucket
}

output "iam_user" {
  value = aws_iam_user.s3_user.name
}

output "iam_access_key" {
  value     = aws_iam_access_key.s3_user_key.id
  sensitive = true
}

output "iam_secret_key" {
  value     = aws_iam_access_key.s3_user_key.secret
  sensitive = true
}
