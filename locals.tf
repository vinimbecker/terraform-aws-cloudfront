locals {
  resource_prefix_name = "${var.service}-${var.stage}"
  origin_access_control_origin_type = "s3"
  signing_behavior = "always"
  signing_protocol = "sigv4"

  enabled = true
  is_ipv6_enabled = var.is_ipv6_enabled
  price_class = var.price_class
  http_version = var.http_version
  default_root_object = var.default_root_object

  compress = true
  allowed_methods = ["GET", "HEAD"]
  cached_methods = ["GET", "HEAD"]

  s3_bucket_id                   = var.s3_bucket_id
  s3_bucket_regional_domain_name = var.s3_bucket_regional_domain_name

  cloudfront_s3_origin_name = "datanscience"
  cloudfront_domain_external = "${var.external_domain_base}"
}