variable "project" {
  type        = string
  description = "Project name used for resource naming."
}

variable "region" {
  type        = string
  description = "AWS region."
  default     = "us-east-1"
}

variable "tags" {
  type        = map(string)
  description = "Common tags applied to resources."
  default     = {}
}
