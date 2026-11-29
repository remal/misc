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

If `user_id` is set, the module attaches a read/write policy scoped to this bucket to that user. Create the user and its S3 credentials manually in the OVHcloud console; US accounts cannot create users through the API.

## Behavior

- Bucket is private. OVHcloud buckets are private by default and the provider exposes no public-access-block resource.
- Server-side encryption with AES256.
- Lifecycle rules: objects expire after `expiration_days` (default 30), incomplete multipart uploads abort after `abort_incomplete_multipart_upload_days` (default 1).
- Changing `service_name`, `bucket_name`, or `region` recreates the bucket.
