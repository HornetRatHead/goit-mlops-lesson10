variable "aws_region" {
  description = "AWS Region to deploy resources"
  type        = string
  default     = "eu-central-1"
}

variable "project_name" {
  description = "Name of the project for tagging"
  type        = string
  default     = "mlops-train-automation"
}
