variable "project_name" {
  description = "Project resource naming prefix"
  type        = string
  default     = "jared-cicd-lab"
}

variable "environment" {
  description = "Deployment environment"
  type        = string
  default     = "lab"
}

variable "aws_region" {
  description = "AWS deployment region"
  type        = string
  default     = "ap-southeast-2"
}

variable "availability_zone" {
  description = "AWS availability zone"
  type        = string
  default     = "ap-southeast-2a"
}

variable "vpc_cidr" {
  description = "VPC IPv4 CIDR block"
  type        = string
  default     = "10.50.0.0/16"
}

variable "public_subnet_cidr" {
  description = "Public subnet IPv4 CIDR block"
  type        = string
  default     = "10.50.1.0/24"
}
