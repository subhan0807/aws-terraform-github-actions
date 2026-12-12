variable "project_name" {
  description = "Project name used for resource naming"
  type        = string
}

variable "ami_id" {
  description = "Ubuntu AMI ID"
  type        = string
}

variable "instance_type" {
  description = "EC2 instance type"
  type        = string
}

variable "subnet_id" {
  description = "Public subnet ID for EC2"
  type        = string
}

variable "security_group_id" {
  description = "Web security group ID"
  type        = string
}

variable "app_bucket_name" {
  description = "Application S3 bucket name"
  type        = string
}

variable "permissions_boundary_arn" {
  description = "IAM permissions boundary ARN"
  type        = string
}
