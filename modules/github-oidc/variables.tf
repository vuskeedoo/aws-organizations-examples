variable "name" {

  description = "Stable resource identifier"
  type        = string
}

variable "environment" {

  description = "One GitHub Environment"
  type        = string
}

variable "subject" {

  description = "Exact repository and environment sub value"
  type        = string
}

variable "provider_arn" {

  description = "Existing GitHub IAM OIDC provider ARN"
  type        = string
}

variable "policy_arns" {

  description = "Reviewed deployment policy ARNs"
  type        = set(string)
  default     = []
}

variable "tags" {

  description = "Additional resource tags"
  type        = map(string)
  default     = {}
}
