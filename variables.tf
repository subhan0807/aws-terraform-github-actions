variable "aws_region" {
  description = "AWS deployment region"
  type        = string
  default     = "ap-south-1"
}

variable "environment" {
  description = "Deployment environment"
  type        = string
  default     = "dev"
}

variable "project_name" {
  description = "Project resource naming prefix"
  type        = string
  default     = "project03"
}

variable "vpc_cidr" {
  description = "VPC CIDR block"
  type        = string
  default     = "10.30.0.0/16"
}

variable "public_subnet_cidrs" {
  description = "Public subnet CIDR blocks"
  type        = list(string)
  default     = ["10.30.1.0/24", "10.30.2.0/24"]
}

variable "availability_zones" {
  description = "Availability zones for public subnets"
  type        = list(string)
  default     = ["ap-south-1a", "ap-south-1b"]
}

variable "instance_type" {
  description = "EC2 instance type"
  type        = string
  default     = "t3.micro"
}

variable "ami_id" {
  description = "Optional Ubuntu AMI ID; blank uses the latest Ubuntu 24.04 AMI"
  type        = string
  default     = ""
}

variable "app_bucket_name" {
  description = "Application S3 bucket name"
  type        = string
  default     = "subhan0807-project03-app-633800810522"
}

variable "permissions_boundary_arn" {
  description = "IAM permissions boundary for the EC2 role"
  type        = string
  default     = "arn:aws:iam::633800810522:policy/Project03EC2PermissionsBoundary"
}
