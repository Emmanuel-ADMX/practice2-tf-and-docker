variable "region" { type = string }

variable "aws_profile" {
  description = "The AWS profile to use for authentication"
  type        = string
}

variable "vpc_id" { type = string }

variable "subnet_id" {
  type    = string
  default = null // If not provided, a public subnet will be selected automatically
}

variable "laptop_ip_cidr" { type = string }

variable "dockerhub_image" {
  type    = string
  default = "fractalemma/nginx-practice:latest"
}

variable "bucket_name" {
  type        = string
  default     = "s3-bucket-for-practice-2-111222"
  description = "Use s3-bucket-for-practice-<your-unique-suffix> to ensure uniqueness"
}
