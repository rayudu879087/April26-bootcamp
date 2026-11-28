module "vpc" {
  source = "terraform-aws-modules/vpc/aws"
  version = "6.6.1"

  name = var.vpc_name
  cidr = var.vpc_cidr
#   name = "my-vpc"
#   cidr = "10.0.0.0/16"

    azs             = ["${var.region}a", "${var.region}b"]
    private_subnets = var.private_subnet_cidrs
    public_subnets  = var.public_subnet_cidrs

#   azs             = ["${var.region}a", "${var.region}b"]
#   private_subnets = ["${var.vpc_cidr.0}/24", "${var.vpc_cidr.1}/24"]
#   public_subnets  = ["${var.vpc_cidr.0}/24", "${var.vpc_cidr.1}/24"]

#   azs             = ["${var.region}a", "${var.region}b", "${var.region}c"]
#   private_subnets = ["${var.vpc_cidr.0}/24", "${var.vpc_cidr.1}/24", "${var.vpc_cidr.2}/24"]
#   public_subnets  = ["${var.vpc_cidr.0}/24", "${var.vpc_cidr.1}/24", "${var.vpc_cidr.2}/24"]

#   azs             = ["eu-west-1a", "eu-west-1b", "eu-west-1c"]
#   private_subnets = ["10.0.1.0/24", "10.0.2.0/24", "10.0.3.0/24"]
#   public_subnets  = ["10.0.101.0/24", "10.0.102.0/24", "10.0.103.0/24"]

  enable_nat_gateway = true
  single_nat_gateway = true
  one_nat_gateway_per_az = false
#   single_nat_gateway = var.do_i_need_1_nat
#   enable_vpn_gateway = true

  enable_dns_hostnames = true
  enable_dns_support   = true
  
  public_subnet_tags = {
    "kubernetes.io/cluster/${var.eks_cluster_name}" = "shared"
    "kubernetes.io/role/elb"                        = "1"
  }

  private_subnet_tags = {
    "kubernetes.io/cluster/${var.eks_cluster_name}" = "shared"
    # "kubernetes.io/role/internal-elb"               = "1" in our use case we dont need the internal ELB
  }

  tags = {
    Terraform = "true"
    Environment = "dev"
  }
}