module "eks" {
  source          = "terraform-aws-modules/eks/aws"
  version         = "~> 20.0"

  cluster_name    = "presidio-eks"
  cluster_version = "1.29"

  vpc_id     = "vpc-07c87c1f8235e45d4"
  subnet_ids = ["subnet-08574d2eee7cf6159", "subnet-0be390754e7d815d7"]
    cluster_endpoint_public_access  = true
  cluster_endpoint_private_access = true
  eks_managed_node_groups = {
    default = {
      min_size     = 1
      max_size     = 3
      desired_size = 2
      instance_types = ["t3.small"]
    }
  
  }

}
