variable "attach" {
  description = "Attach reviewed policies to supplied OUs"
  type        = bool
  default     = false
}

variable "folder" {
  description = "Policy folder"
  type        = string
  default     = null
}

variable "regions" {
  description = "Permitted Regions"
  type        = list(string)
  default     = ["us-west-2", "us-east-1"]
}

variable "tags" {
  description = "Additional resource tags"
  type        = map(string)
  default     = {}
}

variable "targets" {
  description = "OU name to verified ID, empty renders policies only"
  type        = map(string)
  default     = {}
}
