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

resource "ovh_cloud_project_storage_object_bucket_lifecycle_configuration" "this" {
  service_name   = ovh_cloud_storage_object_bucket.this.service_name
  region_name    = ovh_cloud_storage_object_bucket.this.region
  container_name = ovh_cloud_storage_object_bucket.this.name

  rules = [
    {
      id     = "expire-cache-entries"
      status = "enabled"
      expiration = {
        days = var.expiration_days
      }
    },
    {
      id     = "abort-incomplete-multipart-uploads"
      status = "enabled"
      abort_incomplete_multipart_upload = {
        days_after_initiation = var.abort_incomplete_multipart_upload_days
      }
    },
  ]
}
