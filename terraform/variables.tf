variable "aws_region" {
  description = "AWS region where resources will be created."
  type        = string
}

variable "project_name" {
  description = "Name of the project for which resources will be created."
  type        = string
}

variable "vpc_cidr" {
  description = "CIDR block for the VPC."
  type        = string
}

variable "public-subnet_cidr" {
  description = "CIDR block for the frontend subnet."
  type        = string
}

variable "private-subnet_cidr" {
  description = "CIDR block for the backend subnet."
  type        = string
}

variable "database-subnet_cidr" {
  description = "CIDR block for the database subnet."
  type        = string
}

variable  "availability_zones" {
  description = "List of availability zones for the VPC."
  type        = list(string)
}

variable "ami_id" {
  description = "AMI ID for the EC2 instances."
  type        = string
}

variable "instance_type" {
  description = "Instance type for the EC2 instances."
  type        = string
}

variable "key_name" {
  description = "Name of the AWS key pair for SSH access."
  type        = string
}

variable "public_key_path" {
  description = "Path to the public key for SSH access."
  type        = string
}

variable "my_ip" {
  description = "Your public IP address in CIDR format for SSH access."
  type        = string
}