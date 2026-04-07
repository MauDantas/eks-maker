module "eks" {
  source  = "terraform-aws-modules/eks/aws"
  version = "~> 21.0"

  name               = var.cluster_name
  kubernetes_version = var.cluster_version
  cloudwatch_log_group_retention_in_days = null
  
  # Específicas para Sandbox Environment
  create_cloudwatch_log_group = false
  create_iam_role = false
  iam_role_name   = "eksClusterRole"
  create_kms_key        = false
  encryption_config = null
  iam_role_arn = var.cluster_iam_role_arn
  endpoint_public_access  = true
  endpoint_private_access = false
  # Fim das específicas Sandobox environment


  vpc_id     = var.vpc_id
  subnet_ids = var.subnet_ids

  enable_cluster_creator_admin_permissions = false

  eks_managed_node_groups = var.eks_managed_node_groups

  tags = var.tags
}