variable "environment" {
    description = "The environment of the application"
    type = string
    default = "dev"
}

variable "vpc_name" {
  description = "The name of the VPC"
  type = string
  default = "august-eks-vpc"
}

variable "region" {
        description = "The region of the application"
        type = string
        default = "ap-south-1"
}

# variable "eks_cluster_name" {
#   description = "The name of the EKS cluster"
#   type = string
#   default = "eks-cluster"
# }

# variable "app_namepace" {
#   description = "The name of the application namespace"
#   type = string
#   default = "3-tier-app-eks"
# }

# variable "domain_name" {
#   description = "The domain name of the application"
#   type = string
#   default = "livingdevops.org"
# }

# variable "app_subdomain" {
#   description = "The subdomain of the application"
#   type = string
#   default = "devopsdozo"
# }

# variable "prefix" {
#   description = "The prefix of the application"
#   type = string
#   default = "3tier-devopsdozo"
# }