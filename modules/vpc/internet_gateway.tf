resource "aws_internet_gateway" "myigw" {
tags = {
Name = var.igw
}
vpc_id = aws_vpc.myvpc.id
}
