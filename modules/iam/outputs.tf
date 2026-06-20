
output "cluster_role" {
value = aws_iam_role.eks_role.arn
}
output "node_role" {
value = aws_iam_role.node_role.arn
}
