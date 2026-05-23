resource "aws_s3_bucket" "mempoolio_assets" {
  bucket = "mempoolio-assets-nft2025"

  tags = {
    Name    = "mempoolio-images"
    Project = "mempoolio"
  }
}



resource "aws_s3_bucket_public_access_block" "mempoolio_assets" {
  bucket = aws_s3_bucket.mempoolio_assets.id

  block_public_acls       = false
  ignore_public_acls      = false
  block_public_policy     = false
  restrict_public_buckets = false

}

resource "aws_s3_bucket_policy" "mempoolio_assets_public_read" {
  bucket = aws_s3_bucket.mempoolio_assets.id
  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [{
      Effect    = "Allow"
      Principal = "*"
      Action    = "s3:GetObject"
      Resource  = "arn:aws:s3:::mempoolio-assets-nft2025/*"
    }]
  })
}

