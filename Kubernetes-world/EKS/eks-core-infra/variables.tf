variable "eks_cluster_name" {
    description = "The name of the EKS cluster"
    type = string
    default = "august-eks-vpc"
}

variable "eks_cluster_version" {
    description = "The name of the EKS cluster"
    type = string
    default = "1.27"
}

variable "environment" {
    description = "The environment of the EKS cluster"
    type = string
    default = "dev"
}

variable "vpc_cidr" {
    description = "The CIDR block of the VPC"
    type = string
    default = "10.0.0.0/16"
}

variable "private_subnet_cidrs" {
    description = "The CIDR blocks of the private subnets"
    type = list(string)
    default = ["10.0.1.0/24", "10.0.2.0/24"]
    
}

variable "public_subnet_cidrs" {
    description = "The CIDR blocks of the public subnets"
    type = list(string)
    default = ["10.0.101.0/24", "10.0.102.0/24"]
}

variable "do_i_need_1_nat" {

    default = true
    type = bool
    description = "Do I need 1 NAT gateway"
  
}

variable "vpc_name" {
    default = "august-eks-vpc"
    type = string
    description = "The name of the VPC"

}





variable "region" {
        type = string
        description = "The name of project"
}

# variable "environment" {
#     type = string
#     description = "The environment of the project"
# }