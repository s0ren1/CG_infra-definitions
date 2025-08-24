resource "aws_s3_bucket" "this" {
  bucket = var.name

  tags = merge(
    var.tags,
    {
      Name               = var.name
      "backstage.io/name"   = var.name
      "backstage.io/system" = var.system
      "backstage.io/owner"  = var.owner
    }
  )
}

resource "aws_s3_bucket_versioning" "this" {
  bucket = aws_s3_bucket.this.id
  versioning_configuration {
    status = var.versioning ? "Enabled" : "Suspended"
  }
}

resource "aws_s3_bucket_server_side_encryption_configuration" "this" {
  bucket = aws_s3_bucket.this.id
  rule {
    apply_server_side_encryption_by_default {
      sse_algorithm = "aws:kms"
      kms_master_key_id = var.kms_key_id
    }
  }
}
