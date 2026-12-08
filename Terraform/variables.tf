# EKS Variables#

variable "cluster_name" {
  description = "The name of the EKS cluster."
  type        = string
}


#################################################################

#VPC Variables#

variable "region" {
  description = "The AWS region to deploy resources in."
  type        = string
}

variable "name_prefix" {
  description = "Name prefix for resources"
  type        = string
}

variable "vpc_cidr" {
  description = "CIDR block for the VPC"
  type        = string
}

variable "AZs" {
  description = "List of availability zones to use"
  type        = list(string)
}

variable "public_subnet_cidrs" {
  description = "List of CIDR blocks for public subnets"
  type        = list(string)
}

variable "private_subnet_cidrs" {
  description = "List of CIDR blocks for private subnets"
  type        = list(string)
}

variable "create_nat_per_AZ" {
  description = "Whether to create a NAT gateway in each availability zone"
  type        = bool
}

variable "tags" {
  description = "A map of tags to assign to resources"
  type        = map(string)
}
