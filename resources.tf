resource "aws_cloudfront_origin_access_control" "cloudfront_acl" {
  name                              = "ACL - ${local.resource_prefix_name}"
  description                       = "Cloudfront access control"
  origin_access_control_origin_type = local.origin_access_control_origin_type
  signing_behavior                  = local.signing_behavior
  signing_protocol                  = local.signing_protocol
}

resource "aws_cloudfront_distribution" "cloudfront_distribution" {
  origin {
    origin_id                = local.s3_bucket_id
    origin_access_control_id = aws_cloudfront_origin_access_control.cloudfront_acl.id
    domain_name              = local.s3_bucket_regional_domain_name
  }

  enabled             = local.enabled
  is_ipv6_enabled     = local.is_ipv6_enabled
  price_class         = local.price_class
  http_version        = local.http_version
  default_root_object = local.default_root_object

  aliases = [ local.cloudfront_domain_external ]

  default_cache_behavior {
    target_origin_id = local.s3_bucket_id

    compress         = local.compress
    allowed_methods  = local.allowed_methods
    cached_methods   = local.cached_methods

    forwarded_values {
      query_string = false
      
      cookies {
        forward = "none"
      }
    }

    viewer_protocol_policy = "redirect-to-https"
    min_ttl                = 0
    default_ttl            = 3600
    max_ttl                = 86400

    dynamic "function_association" {
      for_each = var.function_associations
      content {
        event_type   = function_association.value.event_type
        function_arn = function_association.value.function_arn
      }
    }
  }

  restrictions {
    geo_restriction {
      restriction_type = "none"
    }
  }

  custom_error_response {
    error_code            = 404
    response_code         = 404
    response_page_path    = "/404.html"
    error_caching_min_ttl = 10
  }

  viewer_certificate {
    acm_certificate_arn      = var.cloudfront_acm_cert_arn
    ssl_support_method       = "sni-only"
    minimum_protocol_version = "TLSv1.2_2021"
  }

}

