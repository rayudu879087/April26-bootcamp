provider "aws" {
    region = "ap-south-1"
    default_tags {
        tags = {
            Environment = "dev"
            Terraform   = "true"
            repo = "April26-bootcamp/Kubernetes-world/EKS/eks-core-infra"
        }
    }
}
