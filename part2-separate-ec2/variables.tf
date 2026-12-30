variable "aws_region" {
  description = "AWS region of your project"
  type        = string
  default     = "ap-south-1"
}

variable "project_name" {
  description = "Prefix used to name resources"
  type        = string
  default     = "tf-part2"
}

variable "vpc_cidr" {
  description = "CIDR block of the VPC"
  type        = string
  default     = "10.20.0.0/16"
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

variable "instance_type" {
  description = "EC2 instance type"
  type        = string
  default     = "t3.micro"
}
