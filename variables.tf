variable "aws_region" { type = string }
variable "project_name" { type = string }

variable "vpc_cidr" { type = string }
variable "azs" { type = list(string) }
variable "public_subnets" { type = list(string) }

variable "cluster_version" { type = string }

variable "node_instance_types" { type = list(string) }
variable "node_desired_size" { type = number }
variable "node_min_size" { type = number }
variable "node_max_size" { type = number }
variable "capacity_type" { type = string }

variable "argocd_chart_version" { type = string }

variable "cluster_iam_role_arn" {
  description = "IAM role ARN for EKS cluster"
  type        = string
}