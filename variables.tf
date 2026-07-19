
# variable "vpc_cidr_block" {}
# variable "subnet_cidr_block" {}
# variable "avail_zone" {}
# variable "env_prefix" {}
# variable "instance_type" {}

variable "environment" {
  type        = string
  description = "Deployment environment"
}

variable "project_name" {
  type        = string
  description = "Project name"
}

variable "aws_region" {
  type        = string
  description = "AWS region"
}

variable "vpc_cidr" {
  type        = string
  description = "CIDR block for the VPC"
}

variable "bucket_suffix" {
  type        = string
  description = "Unique suffix for S3 bucket"
}

variable "tags" {
  type        = map(string)
  description = "Common resource tags"
}

variable "subnets" {
  type = map(object({
    cidr      = string
    az        = string
    is_public = bool
  }))
  description = "Subnet configuration"
}

variable "ec2_instances" {
  type = map(object({
    instance_type = string
    subnet_key    = string
  }))

  description = "EC2 instance configuration"
}