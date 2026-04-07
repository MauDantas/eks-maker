variable "cluster_name" { type = string }
variable "cluster_version" { type = string }
variable "vpc_id" { type = string }
variable "subnet_ids" { type = list(string) }
variable "eks_managed_node_groups" { type = any }
variable "tags" { type = map(string) }

variable "cluster_iam_role_arn" {
  description = "IAM role ARN for EKS cluster"
  type        = string
}