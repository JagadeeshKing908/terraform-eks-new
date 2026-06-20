resource "aws_eks_node_group" "eks_node_group" {
  cluster_name    = var.cluster_name
  node_group_name = "${var.cluster_name}_nodes"
  node_role_arn   = var.node_role
  subnet_ids = var.subnet_ids
  scaling_config {
    desired_size = var.desired_size
    max_size     = var.max_size
    min_size     = var.min_size
  }
  remote_access {
    ec2_ssh_key = var.remote_access_key
  }
  instance_types = [var.instance_types]
  update_config {
    max_unavailable = 1
  }
}
