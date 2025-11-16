variable "ami_id" {
  type        = string
  description = "AMI ID for EC2 instance"
}

variable "instance_type" {
  type        = string
  description = "EC2 instance type"
}

variable "instance_name" {
  type        = string
  description = "Name tag for EC2 instance"
}

variable "subnet_id" {
  type        = string
  description = "Subnet ID for EC2"
}

variable "vpc_security_group_ids" {
  type        = list(string)
  description = "Security groups for EC2"
}

variable "key_name" {
  type        = string
  description = "SSH key name"
}
