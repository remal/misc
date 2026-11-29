output "bucket_name" {
  value       = ovh_cloud_storage_object_bucket.this.name
  description = "Name of the bucket."
}

output "region" {
  value       = ovh_cloud_storage_object_bucket.this.region
  description = "Region of the bucket."
}

output "virtual_host" {
  value       = ovh_cloud_storage_object_bucket.this.current_state.virtual_host
  description = "Virtual host of the bucket, usable as the S3 endpoint."
}
