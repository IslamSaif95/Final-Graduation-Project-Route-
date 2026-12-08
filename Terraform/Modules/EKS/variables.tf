variable "cluster_name" {
  type = string
}

variable "cluster_subnet_ids" {
  description = "Public + private subnets for the control plane"
  type        = list(string)
}

variable "node_subnet_ids" {
  description = "Private subnets for the worker nodes"
  type        = list(string)
}
