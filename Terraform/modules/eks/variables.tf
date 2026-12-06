variable "project_name" {
  description = "The name of the project."
  type        = string
  default     = "my-eks-project"
}

variable "eks_version" {
  description = "The version of the EKS cluster."
  type        = string
  default     = "1.21"
}

variable "enable_cluster_creator_admin_permissions" {
  description = "Whether to enable admin permissions for the cluster creator."
  type        = bool
  default     = true
}

variable "enable_encryption" {
  description = "Whether to enable encryption for the EKS cluster."
  type        = bool
  default     = true
}

variable "enable_private_endpoint" {
  description = "Whether to enable private endpoint for the EKS cluster."
  type        = bool
  default     = true
}

variable "enable_public_endpoint" {
  description = "Whether to enable public endpoint for the EKS cluster."
  type        = bool
  default     = true
}
