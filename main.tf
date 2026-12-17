module "vpc" {
  source = "./VPC"

  vpc_name           = "bb-eks-vpc"
  vpc_cidr           = "10.0.0.0/16"
  pub_subnet_cidr_1  = "10.0.1.0/24"
  pub_subnet_cidr_2  = "10.0.2.0/24"
  pub_subnet_az_1    = "ap-south-2a"
  pub_subnet_az_2    = "ap-south-2b"
  priv_subnet_cidr_1 = "10.0.10.0/24"
  priv_subnet_cidr_2 = "10.0.20.0/24"
  priv_subnet_az_1   = "ap-south-2a"
  priv_subnet_az_2   = "ap-south-2b"
}

output "vpc_id" {
  value = module.vpc.vpc_id
}

output "public_subnet_ids" {
  value = module.vpc.public_subnet_ids
}

output "private_subnet_ids" {
  value = module.vpc.private_subnet_ids
}

output "security_group_id" {
  value = module.vpc.security_group_id
}

module "eks" {
  source = "./EKS"

  cluster_name       = "bb-eks-cluster"
  public_subnet_ids  = module.vpc.public_subnet_ids
  private_subnet_ids = module.vpc.private_subnet_ids
  security_group_id  = module.vpc.security_group_id
  node_instance_type = "c7i-flex.large"
  key_name           = "Umesh_Hyd_KP_1"
}

output "eks_configure_command" {
  value = module.eks.configured
}