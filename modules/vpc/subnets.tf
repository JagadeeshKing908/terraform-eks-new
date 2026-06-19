resource "aws_subnet" "public_subnet" {
vpc_id = aws_vpc.myvpc.id
count = length(var.public_cidr_block)
tags = {
Name = "public-subnet-${count.index + 1}"
}
availability_zone = var.public_availability_zones[count.index]
cidr_block = var.public_cidr_block[count.index]
map_public_ip_on_launch = true
}
resource "aws_subnet" "private_subnet" {
vpc_id = aws_vpc.myvpc.id
count = length(var.private_cidr_block)
tags = {
Name = "private-subnet-${count.index + 1}"
}
availability_zone = var.private_availability_zones[count.index]
cidr_block = var.private_cidr_block[count.index]

}
