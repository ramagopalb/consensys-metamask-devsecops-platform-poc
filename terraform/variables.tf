variable "aws_region" {
  description = "AWS region"
  type        = string
  default     = "eu-west-2"
}

variable "project_name" {
  description = "Project prefix for all resources"
  type        = string
  default     = "consensys-poc"
}

variable "environment" {
  description = "Deployment environment"
  type        = string
  default     = "production"
}

variable "domain_name" {
  description = "Base domain name for the platform"
  type        = string
  default     = "consensys-poc.example.com"
}
