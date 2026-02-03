variable "environment" {
  description = "Environment name"
  type        = string
  default     = "production"
}

variable "aws_region_eu" {
  description = "AWS EU region"
  type        = string
  default     = "eu-west-1"
}

variable "aws_region_us" {
  description = "AWS US region"
  type        = string
  default     = "us-east-1"
}

variable "instance_type_web" {
  description = "Instance type for web servers"
  type        = string
  default     = "t3.large"
}
