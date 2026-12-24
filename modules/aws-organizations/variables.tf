# Organization
variable "prefix" {
  description = "Account name prefix"
  type        = string
  default     = "company"
}

variable "create_organization" {
  description = "For a standalone management account only"
  type        = bool
  default     = false
}

# Organizational units
variable "units" {
  description = "OU key to nullable parent key"
  type        = map(string)
}

variable "manage_units" {
  description = "Provision OU tree or import before applying"
  type        = bool
  default     = false
}

variable "existing_ou_ids" {
  description = "Existing OU IDs if provisioned outside this stack"
  type        = map(string)
  default     = {}
}

# Member accounts
variable "accounts" {
  description = "Stable key to account ID and parent OU"
  type        = map(object({ id = string, ou = string }))
}

variable "create_members" {
  description = "Provision member accounts using supplied unique email addresses"
  type        = bool
  default     = false
}

variable "emails" {
  description = "Unique member account addresses by key"
  type        = map(string)
  default     = {}
}

# Resource tags
variable "tags" {
  description = "Additional resource tags"
  type        = map(string)
  default     = {}
}
