resource "aws_instance" "myinstance" {
tags = {
Name = var.instance_name
}
ami = var.ami_id
instance_type = var.instance_type
key_name = var.key_name
vpc_security_group_ids = var.security_groups
subnet_id = var.subnet_ids
root_block_device {
volume_size = var.volume_size
}
}
