terraform {
  required_version = "~> 1.17"

  backend "gcs" {
    bucket = "remal-misc-terraform-state"
    prefix = "gradle-build-cache"
  }

  required_providers {
    ovh = {
      source  = "ovh/ovh"
      version = "2.26.0"
    }
  }
}

# Endpoint comes from OVH_ENDPOINT in .env.ovh (ovh-us).
provider "ovh" {}

# OVHcloud S3-compatible buckets are private by default; the provider exposes
# no public-access-block resource.
resource "ovh_cloud_storage_object_bucket" "bucket" {
  service_name = var.service_name
  name         = var.bucket_name
  region       = var.region

  encryption = {
    algorithm = "AES256"
  }

  tags = var.tags
}

resource "ovh_cloud_storage_object_bucket_lifecycle" "lifecycle" {
  service_name = ovh_cloud_storage_object_bucket.bucket.service_name
  bucket_id    = ovh_cloud_storage_object_bucket.bucket.id

  rules = [
    {
      id     = "expire-cache-entries"
      status = "ENABLED"
      expiration = {
        days = var.expiration_days
      }
    },
    {
      id     = "abort-incomplete-multipart-uploads"
      status = "ENABLED"
      abort_incomplete_multipart_upload = {
        days_after_initiation = var.abort_incomplete_multipart_upload_days
      }
    },
  ]
}

# OVHcloud object storage uses arn:aws:s3::: ARNs despite not being AWS.
# Attaches to a user created manually in the OVHcloud console; US accounts
# cannot create users through the API (POST /cloud/project/{id}/user -> 403).
resource "ovh_cloud_project_user_s3_policy" "policy" {
  count = var.user_id != null ? 1 : 0

  service_name = var.service_name
  user_id      = var.user_id

  policy = jsonencode({
    Statement = [{
      Sid    = "GradleBuildCacheBucketReadWrite"
      Effect = "Allow"
      Action = [
        "s3:GetObject",
        "s3:PutObject",
        "s3:DeleteObject",
        "s3:ListBucket",
        "s3:ListMultipartUploadParts",
        "s3:ListBucketMultipartUploads",
        "s3:AbortMultipartUpload",
        "s3:GetBucketLocation",
      ]
      Resource = [
        "arn:aws:s3:::${var.bucket_name}",
        "arn:aws:s3:::${var.bucket_name}/*",
      ]
    }]
  })
}
