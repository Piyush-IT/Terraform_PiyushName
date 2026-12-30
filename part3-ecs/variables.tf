variable "aws_region" {
  description = "AWS region of your project"
  type        = string
  default     = "ap-south-1"
}

variable "project_name" {
  description = "Prefix used to name resources"
  type        = string
  default     = "tf-part3"
}

variable "vpc_cidr" {
  description = "CIDR block of the VPC"
  type        = string
  default     = "10.30.0.0/16"
}

variable "frontend_port" {
  description = "Port of the Express frontend"
  type        = number
  default     = 3000
}

variable "backend_port" {
  description = "Port of the Flask backend"
  type        = number
  default     = 5000
}

variable "image_tag" {
  description = "Docker image tag to deploy"
  type        = string
  default     = "v1"
}

variable "desired_count" {
  description = "Tasks per ECS service"
  type        = number
  default     = 1
}
