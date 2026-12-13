variable "org_prefix" {
  description = "Short organization prefix for CAF naming."
  type        = string
  default     = "ent"
}

variable "environment" {
  description = "Target landing zone environment."
  type        = string
  default     = "prod"
}

variable "location" {
  description = "Primary Azure region."
  type        = string
  default     = "centralindia"
}

variable "landing_zone_rgs" {
  description = "Core resource groups provisioned before wave execution."
  type        = list(string)
  default     = ["connectivity", "identity", "management", "migration", "workloads"]
}

variable "tags" {
  description = "Mandatory governance tags."
  type        = map(string)
  default     = {}
}
