# ============================================
# S3 bucket EU (secure)
# Region: eu-west-1
# ============================================

resource "aws_s3_bucket" "app_data" {
  bucket = "my-company-app-data"
  
  tags = {
    Name        = "app-data"
    Environment = "production"
    Team        = "backend"
  }
}

resource "aws_s3_bucket_versioning" "app_data" {
  bucket = aws_s3_bucket.app_data.id
  
  versioning_configuration {
    status = "Enabled"  # ✅ Good practice
  }
}

resource "aws_s3_bucket_server_side_encryption_configuration" "app_data" {
  bucket = aws_s3_bucket.app_data.id
  
  rule {
    apply_server_side_encryption_by_default {
      sse_algorithm = "AES256"  # ✅ Encrypted
    }
  }
}

# ============================================
# S3 bucket US (public - SECURITY RISK)
# Region: us-east-1
# ============================================

resource "aws_s3_bucket" "public_assets" {
  provider = aws.us
  bucket   = "my-company-public-assets"
  
  tags = {
    Name = "public-assets"
  }
}

resource "aws_s3_bucket_public_access_block" "public_assets" {
  provider = aws.us
  bucket   = aws_s3_bucket.public_assets.id
  
  block_public_acls       = false  # ⚠️ Allows public ACLs
  block_public_policy     = false  # ⚠️ Allows public policy
  ignore_public_acls      = false
  restrict_public_buckets = false
}

# ⚠️ Public read access (security risk for InfraScope to detect)
resource "aws_s3_bucket_policy" "public_assets" {
  provider = aws.us
  bucket   = aws_s3_bucket.public_assets.id
  
  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Sid       = "PublicReadGetObject"
        Effect    = "Allow"
        Principal = "*"
        Action    = "s3:GetObject"
        Resource  = "${aws_s3_bucket.public_assets.arn}/*"
      }
    ]
  })
}

# ============================================
# Orphaned EBS volume (unused, wasting money)
# Region: eu-west-1
# ============================================

resource "aws_ebs_volume" "orphaned" {
  availability_zone = "eu-west-1a"
  size              = 100
  type              = "gp3"
  
  tags = {
    Name   = "orphaned-volume"
    Status = "unused"  # ⚠️ Not attached to any instance
  }
}

# Cost: ~10€/month wasted
