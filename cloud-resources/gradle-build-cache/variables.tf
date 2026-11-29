variable "service_name" {
  type        = string
  default     = "7b00845eea5e478abf3786ecf1202355"
  description = "ID of the OVHcloud public cloud project."
}

variable "user_id" {
  type        = string
  default     = null
  description = "ID of the manually created OVHcloud user the bucket policy attaches to. If null, no policy is created."
}

variable "bucket_name" {
  type        = string
  default     = "remal-gradle-build-cache"
  description = "Bucket name. Must be globally unique and DNS-compatible."

  validation {
    condition     = can(regex("^[a-z0-9][a-z0-9.-]{1,61}[a-z0-9]$", var.bucket_name))
    error_message = "Bucket name must be 3-63 characters of lowercase letters, digits, dots and hyphens, starting and ending with a letter or a digit."
  }
}

variable "region" {
  type        = string
  default     = "US-EAST-VA"
  description = "Region identifier where the bucket is created, upper-case (e.g. US-EAST-VA, GRA, SBG). Changing this recreates the bucket."

  validation {
    condition     = var.region == upper(var.region)
    error_message = "Region must be upper-case (e.g. GRA, SBG, BHS)."
  }
}

variable "expiration_days" {
  type        = number
  default     = 30
  description = "Number of days after which cached objects are deleted."
}

variable "abort_incomplete_multipart_upload_days" {
  type        = number
  default     = 1
  description = "Number of days after initiation before an incomplete multipart upload is aborted."
}

variable "tags" {
  type        = map(string)
  default     = {}
  description = "Metadata tags for the bucket."
}
