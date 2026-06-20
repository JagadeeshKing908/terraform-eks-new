output "public_subnet" {
value = aws_subnet.public_subnet[*].id
}
output "private_subnet" {
  value = aws_subnet.private_subnet[*].id
}
output "vpc" {
value = aws_vpc.myvpc.id
}
output "security_groups" {
value = aws_security_group.security_groups[*].id
}
