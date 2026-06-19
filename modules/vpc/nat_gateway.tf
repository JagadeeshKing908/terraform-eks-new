resource "aws_eip" "myeip" {
domain = "vpc"
}
resource "aws_nat_gateway" "mynat" {
tags = {
Name = var.nat
}
subnet_id = aws_subnet.public_subnet[0].id
allocation_id = aws_eip.myeip.id
}
