output "bucket_name" {
  value       = ovh_cloud_storage_object_bucket.bucket.name
  description = "Name of the bucket."
}

output "region" {
  value       = ovh_cloud_storage_object_bucket.bucket.region
  description = "Region of the bucket."
}

output "virtual_host" {
  value       = ovh_cloud_storage_object_bucket.bucket.current_state.virtual_host
  description = "Virtual host of the bucket, usable as the S3 endpoint."
}

output "access_key_id" {
  value       = ovh_cloud_project_user_s3_credential.credentials.access_key_id
  description = "S3 access key ID of the bucket user."
}

output "secret_access_key" {
  value       = ovh_cloud_project_user_s3_credential.credentials.secret_access_key
  sensitive   = true
  description = "S3 secret access key of the bucket user."
}
