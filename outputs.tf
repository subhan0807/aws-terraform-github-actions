output "vpc_id" {
  description = "Created VPC ID"
  value       = module.networking.vpc_id
}

output "ec2_instance_id" {
  description = "Created EC2 instance ID"
  value       = module.compute.instance_id
}

output "elastic_ip" {
  description = "EC2 Elastic IP address"
  value       = module.compute.public_ip
}

output "application_url" {
  description = "Nginx application URL"
  value       = "http://${module.compute.public_ip}"
}

output "s3_bucket_name" {
  description = "Application S3 bucket"
  value       = aws_s3_bucket.app.bucket
}

output "ec2_iam_role" {
  description = "EC2 IAM role"
  value       = module.compute.iam_role_name
}

output "selected_ami_id" {
  description = "Ubuntu AMI used by EC2"
  value       = local.selected_ami_id
}
