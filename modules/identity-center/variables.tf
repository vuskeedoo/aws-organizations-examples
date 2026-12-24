variable "instance_arn" {

  description = "Identity Center instance ARN"
  type        = string
}

variable "group_ids" {

  description = "Group key to identity store ID"
  type        = map(string)
}

variable "members" {

  description = "Member account name to ID and leaf OU, excluding management"
  type        = map(object({ id = string, ou = string }))
}

variable "management_id" {

  description = "Forbidden management account ID"
  type        = string
  default     = "111111111111"
}

variable "config_dir" {

  description = "Group mapping folder"
  type        = string
  default     = null
}

variable "tags" {

  description = "Additional resource tags"
  type        = map(string)
  default     = {}
}
