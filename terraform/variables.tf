variable "aws_region" {
  description = "AWS region"
  type        = string
  default     = "us-east-1"
}

variable "project_name" {
  description = "Project name"
  type        = string
  default     = "spring-boot-lambda"
}

variable "artifact_path" {
  description = "Path to the Lambda deployment package"
  type        = string
  default     = "../target"
}