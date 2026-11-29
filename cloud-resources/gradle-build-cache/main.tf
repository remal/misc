# OVHcloud S3-compatible buckets are private by default; the provider exposes
# no public-access-block or bucket-policy resource.
resource "ovh_cloud_storage_object_bucket" "this" {
  service_name = var.service_name
  name         = var.bucket_name
  region       = var.region

  encryption = {
    algorithm = "AES256"
  }

  tags = var.tags
}

resource "ovh_cloud_storage_object_bucket_lifecycle" "this" {
  service_name = ovh_cloud_storage_object_bucket.this.service_name
  bucket_id    = ovh_cloud_storage_object_bucket.this.id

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
