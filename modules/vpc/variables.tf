variable "project" { type = string }
variable "environment" { type = string }

variable "vpc_cidr" {
  type = string
}

variable "azs" {
  type        = list(string)
  description = "List of AZs to use (e.g., [\"us-east-1a\",\"us-east-1b\"])."
}

variable "public_subnet_cidrs" {
  type = list(string)
}

variable "private_subnet_cidrs" {
  type = list(string)
}

variable "tags" {
  type    = map(string)
  default = {}
}

variable "enable_flow_logs" {
  type        = bool
  description = "Enable VPC Flow Logs to CloudWatch."
  default     = true
}

variable "flow_logs_retention_in_days" {
  type        = number
  description = "CloudWatch log retention for VPC Flow Logs."
  default     = 14
}

variable "flow_logs_traffic_type" {
  type        = string
  description = "Traffic type to log: ACCEPT, REJECT, or ALL."
  default     = "ALL"
}
