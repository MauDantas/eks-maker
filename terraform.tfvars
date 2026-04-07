aws_region   = "us-east-1"
project_name = "lab-eks"

vpc_cidr = "10.0.0.0/16"

azs = ["us-east-1a", "us-east-1b"]

public_subnets = [
  "10.0.1.0/24",
  "10.0.2.0/24"
]

cluster_version = "1.35"

node_instance_types = ["t3a.small"]

node_desired_size = 1
node_min_size     = 1
node_max_size     = 1

capacity_type = "ON_DEMAND"

argocd_chart_version = "9.4.17"

cluster_iam_role_arn = "arn:aws:iam::905418235189:role/eksClusterRole"