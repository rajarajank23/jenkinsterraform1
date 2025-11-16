variable "lock_table_name" {
  description = "The name of the DynamoDB table for Terraform state locking."
  type        = string
}

variable "aws_region" {
  description = "The AWS region where resources will be created."
  type        = string
}

variable "s3_bucket_name" {
  description = "The name of the S3 bucket for storing Terraform state."
  type        = string
}

variable "availability_zone" {
  description = "The availability zone to use for the EC2 instance."
  type        = string
}