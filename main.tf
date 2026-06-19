module "vpc" {
source = "./modules/vpc"

vpc_name = "myvpc"
vpc_cidr_block = "192.168.0.0/16"

public_cidr_block = [
"192.168.1.0/24",
"192.168.2.0/24",
"192.168.3.0/24"
]
public_availability_zones = [
"ap-south-1a",
"ap-south-1b",
"ap-south-1c"
]
private_cidr_block = [
"192.168.4.0/24",
"192.168.5.0/24",
"192.168.6.0/24"
]
private_availability_zones = [
"ap-south-1a",
"ap-south-1b",
"ap-south-1c"
]

igw = "myigw"
nat = "mynat"

}
