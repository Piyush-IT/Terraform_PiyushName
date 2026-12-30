variable "aws_region" {
  description = "AWS region of your project"
  type        = string
  default     = "ap-south-1"
}

variable "bucket_prefix" {
  description = "Prefix for the state bucket name"
  type        = string
  default     = "tfstate"
}
