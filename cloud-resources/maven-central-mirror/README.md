# maven-central-mirror

Terraform module that creates an OVHcloud S3-compatible object storage bucket used as a Maven Central mirror. A proxy running in GitHub Actions read-through caches artifacts in this bucket.

## Usage

```terraform
module "maven_central_mirror" {
  source = "./cloud-resources/maven-central-mirror"

  bucket_name = "my-maven-central-mirror"
  region      = "US-EAST-VA"
}
```

The provider authenticates with the standard OVH API credentials (`OVH_APPLICATION_KEY`, `OVH_APPLICATION_SECRET`, `OVH_CONSUMER_KEY`).

The module also creates an OVHcloud user with the `objectstore_operator` role and attaches a read/write policy scoped to this bucket. S3 credentials for the user are created manually in the OVHcloud console.

## Behavior

- Bucket is private. OVHcloud buckets are private by default and the provider exposes no public-access-block resource.
- Server-side encryption with AES256.
- Lifecycle rules: objects expire after `expiration_days` (default 30), incomplete multipart uploads abort after `abort_incomplete_multipart_upload_days` (default 1).
- Changing `service_name`, `bucket_name`, or `region` recreates the bucket.
