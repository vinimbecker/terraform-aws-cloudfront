variable "s3_bucket_id" {
  description = "Nome do bucket S3"
  type        = string
}

variable "s3_bucket_regional_domain_name" {
  description = "Domain name regional do bucket S3"
  type        = string
}

variable "cloudflare_account_id" {
  description = "Cloudflare Account ID"
  type = string
}

variable "cloudfront_acm_cert_arn" {
  description = "ARN of the ACM certificate for CloudFront"
  type = string
}

variable "external_domain_base" {
  description = "Base external domain for CloudFront"
  type = string
}

variable "cloudflare_zone_id" {
  description = "Cloudflare Zone ID"
  type = string
}

variable "service" {
  description = "Service name"
  type        = string
  default     = "terraform-cdn"
}

variable "stage" {
  description = "Stage (dev or prod)"
  type        = string
  default     = "dev"
}

variable "function_associations" {
  description = "Function_association in default_cache_behavior"
  type = list(object({
    event_type   = string
    function_arn = string
  }))
  default = []
}

variable "is_ipv6_enabled" {
  description = "Enable IPv6"
  type        = bool
  default     = false
}

variable "price_class" {
  description = "Price class for CloudFront distribution"
  type        = string
  default     = "PriceClass_100"
}

variable "http_version" {
  description = "HTTP version for CloudFront distribution"
  type        = string
  default     = "http2"
}

variable "default_root_object" {
  description = "Default root object for CloudFront distribution"
  type        = string
  default     = "index.html"
}
