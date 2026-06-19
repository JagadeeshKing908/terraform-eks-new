output "public_subnet" {
value = aws_vpc.myvpc[*].id
}
output "private_subnet" {
  value = aws_vpc.myvpc[*].id
}
