module eks {
  source = "terraform-aws-modules/eks/aws"
  version = ">= 18.0.0"

  cluster_name    = "${var.project_name}-eks-cluster"
  cluster_version = "${var.eks_version}"
  cluster_iam_role_name = "${var.project_name}-eks-cluster-role"

  cluster_computing_config = {
    enabled = true
    node_pools = ["general-purpose" , "system"]
  }

  vpc_id     = module.vpc.vpc_id    
  subnet_ids = module.vpc.private_subnet_ids

  cluster_endpoint_private_access = var.enable_private_endpoint
  cluster_endpoint_public_access  = var.enable_public_endpoint

  authentication_mode = "API"

  cluster_encryption_config = {
    enabled = var.enable_encryption
    resources = ["secrets"]
  }

  cluster_enabled_log_types = [
    "api",
    "audit",
    "authenticator",
    "controllerManager",
    "scheduler"
  ]

  enable_cluster_creator_admin_permissions = varenable_cluster_creator_admin_permissions

}