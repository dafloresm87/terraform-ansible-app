variable "aws_region" {
  description = "AWS region"
  type        = string
}

variable "aws_access_key" {
  description = "Access key"
  type        = string
  sensitive   = true
}

variable "aws_secret_key" {
  description = "Secret key"
  type        = string
  sensitive   = true
}

variable "instance_type" {
  description = "EC2 Instance type"
  type        = string
  default     = "t2.micro"
}
