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
module "iam" {
source = "./modules/iam"
}
module "eks" {
source = "./modules/eks"
cluster_name = "jagadeesh_cluster"
cluster_role = module.iam.cluster_role
subnet_ids = concat(
module.vpc.public_subnet,
module.vpc.private_subnet
)
depends_on = [
  module.iam,
  module.vpc
]
}
module "nodegroup" {
source = "./modules/node_group"
cluster_name = module.eks.cluster_name
node_role = module.iam.node_role
subnet_ids = concat(
module.vpc.private_subnet
)
desired_size = 2
max_size = 4
min_size = 2
remote_access_key = "New_key"
instance_types = "t3.small"
depends_on = [
  module.iam,
  module.eks
]
}
module "bastion" {
source = "./modules/bastion"
instance_name = "bastion-host"
ami_id = "ami-0e38835daf6b8a2b9"
instance_type = "t3.micro"
key_name = "New_key"
security_groups = concat(
  module.vpc.security_groups
)
subnet_ids = module.vpc.public_subnet[0]
volume_size = 10
depends_on = [
module.vpc
]
}
