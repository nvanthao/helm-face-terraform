variable "name" {
  description = "Name prefix for all storage resources"
  type        = string
  default     = "demo"
}

variable "environment" {
  description = "Deployment environment (e.g. staging, production)"
  type        = string
  default     = "staging"
}

variable "retention_days" {
  description = "Number of days to retain stored objects"
  type        = number
  default     = 30
}
