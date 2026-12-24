variable "actions" {
  description = "Explicit actions"
  type        = list(string)
}

variable "legacy_user" {
  description = "Documented migration exception only"
  type        = bool
  default     = false
}

variable "name" {
  description = "Stable resource identifier"
  type        = string
}

variable "resources" {
  description = "Resource ARNs"
  type        = list(string)
}

variable "tags" {
  description = "Additional resource tags"
  type        = map(string)
  default     = {}
}

variable "trusted_role_arn" {
  description = "Trusted role in source account"
  type        = string
}
