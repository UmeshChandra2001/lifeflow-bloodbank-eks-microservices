variable "cluster_name" {
  description = "The name of the EKS cluster"
  type        = string
  default     = "my-eks-cluster"
}

variable "public_subnet_ids" {
  description = "List of public subnet IDs from the VPC module"
  type        = list(string)
}

variable "private_subnet_ids" {
  description = "List of private subnet IDs from the VPC module"
  type        = list(string)
}

variable "security_group_id" {
  description = "Security group ID from the VPC module"
  type        = string
}

variable "node_instance_type" {
  description = "EC2 instance type for EKS worker nodes"
  type        = string
  default     = "c7i-flex.large"
}

variable "key_name" {
  description = "EC2 Key Pair name for SSH access to nodes"
  type        = string
  default     = "Umesh_Hyd_KP_1"
}
