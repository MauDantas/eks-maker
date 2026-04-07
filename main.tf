locals {
  name = var.project_name

  tags = {
    Project   = var.project_name
    ManagedBy = "Terraform"
  }
}

module "vpc" {
  source = "./modules/vpc"

  name           = local.name
  vpc_cidr       = var.vpc_cidr
  azs            = var.azs
  public_subnets = var.public_subnets

  tags = local.tags
}

module "eks" {
  source = "./modules/eks"

  cluster_name    = "${local.name}-eks"
  cluster_version = var.cluster_version

  vpc_id     = module.vpc.vpc_id
  subnet_ids = module.vpc.public_subnet_ids

  cluster_iam_role_arn = var.cluster_iam_role_arn


  eks_managed_node_groups = {
    # default = {
    #   instance_types = var.node_instance_types

    #   desired_size = var.node_desired_size
    #   min_size     = var.node_min_size
    #   max_size     = var.node_max_size

    #   capacity_type = var.capacity_type
    # }
  }

  tags = local.tags
}

module "argocd" {
  source = "./modules/argocd"

  chart_version = var.argocd_chart_version

  depends_on = [module.eks]
}