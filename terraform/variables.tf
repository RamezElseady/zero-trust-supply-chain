variable "aws_region" {
  description = "AWS region to deploy resources"
  type        = string
  default     = "eu-north-1"
}

variable "project_name" {
  description = "Base name for project resources"
  type        = string
  default     = "zero-trust-demo"
}

variable "github_repo" {
  description = "GitHub repository in owner/repo format (case-sensitive)"
  type        = string
  default     = "RamezElseady/zero-trust-supply-chain"
}