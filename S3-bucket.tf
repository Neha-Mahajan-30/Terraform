# Create S3 Bucket
resource "aws_s3_bucket" "my_bucket" {
  bucket = "neha-terraform-demo-2026-unique"

  tags = {
    Name        = "MyTerraformBucket"
    Environment = "Dev"
  }
}
