variable "aws_region" {
  type        = string
  description = "AWS region for the lab stack"
  default     = "ap-southeast-2"
}

variable "project_name" {
  type        = string
  description = "Name prefix for resources"
  default     = "portfolio-lab"
}

variable "environment" {
  type        = string
  description = "Environment tag"
  default     = "lab"
}
