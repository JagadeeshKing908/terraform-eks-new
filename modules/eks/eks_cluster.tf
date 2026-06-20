resource "aws_eks_cluster" "eks_cluster" {
  name     = var.cluster_name
  version  = "1.34"
  role_arn = var.cluster_role
  vpc_config {
    subnet_ids = var.subnet_ids
    endpoint_public_access = true
    endpoint_private_access = true
  }

}
