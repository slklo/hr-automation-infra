variable "name_prefix" {
  description = "Prefix used for frontend resources."
  type        = string
  default     = "hr-automation"
}

variable "environment" {
  description = "Deployment environment name."
  type        = string
  default     = "production"
}

variable "index_document" {
  description = "Default object served by CloudFront."
  type        = string
  default     = "index.html"
}

variable "error_document" {
  description = "Fallback object for frontend errors."
  type        = string
  default     = "index.html"
}

variable "cloudfront_price_class" {
  description = "CloudFront price class."
  type        = string
  default     = "PriceClass_100"

  validation {
    condition = contains(
      ["PriceClass_All", "PriceClass_200", "PriceClass_100"],
      var.cloudfront_price_class
    )
    error_message = "Use PriceClass_All, PriceClass_200, or PriceClass_100."
  }
}

variable "tags" {
  description = "Tags applied to frontend resources."
  type        = map(string)
  default     = {}
}