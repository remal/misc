# gradle-build-cache

Terraform module that creates an OVHcloud S3-compatible object storage bucket for a Gradle build cache.

## Usage

```terraform
module "gradle_build_cache" {
  source = "./cloud-resources/gradle-build-cache"

  bucket_name = "my-gradle-build-cache"
  region      = "US-EAST-VA"
}
```

The provider authenticates with the standard OVH API credentials (`OVH_APPLICATION_KEY`, `OVH_APPLICATION_SECRET`, `OVH_CONSUMER_KEY`).

The module also creates an OVHcloud user with the `objectstore_operator` role, S3 credentials, and a policy scoped to read/write this bucket only. The credentials are exported as the `access_key_id` and `secret_access_key` outputs.

## Behavior

- Bucket is private. OVHcloud buckets are private by default and the provider exposes no public-access-block resource.
- Server-side encryption with AES256.
- Lifecycle rules: objects expire after `expiration_days` (default 30), incomplete multipart uploads abort after `abort_incomplete_multipart_upload_days` (default 1).
- Changing `service_name`, `bucket_name`, or `region` recreates the bucket.
