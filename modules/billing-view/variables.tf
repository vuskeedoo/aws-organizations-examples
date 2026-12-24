variable "name" {

  description = "Stable resource identifier"
  type        = string
}

variable "accounts" {

  description = "Included linked account IDs"
  type        = list(string)
}

variable "source_arn" {

  description = "Primary billing view ARN"
  type        = string
}

variable "recipient" {

  description = "Member account receiving the view"
  type        = string
}

variable "tags" {

  description = "Additional resource tags"
  type        = map(string)
  default     = {}
}
