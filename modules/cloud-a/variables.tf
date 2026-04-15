variable "name" {
  description = "Name prefix for all resources"
  type        = string
  default     = "demo"
}

variable "environment" {
  description = "Deployment environment (e.g. staging, production)"
  type        = string
  default     = "staging"
}

variable "node_count" {
  description = "Number of nodes in the cluster"
  type        = number
  default     = 3
}

variable "region" {
  description = "Target region for the cluster deployment"
  type        = string
  default     = "us-east-1"
}
