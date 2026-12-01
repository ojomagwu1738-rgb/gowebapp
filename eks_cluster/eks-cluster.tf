module "eks" {
  source  = "terraform-aws-modules/eks/aws"
  version = "21.30.2"

  name               = local.cluster_name
  kubernetes_version = var.kubernetes_version

  vpc_id     = module.vpc.vpc_id
  subnet_ids = module.vpc.private_subnets

  enable_irsa                              = true
  enable_cluster_creator_admin_permissions = true

  # Needed to run kubectl from outside the VPC. For anything beyond a demo,
  # also set endpoint_public_access_cidrs = ["<your-ip>/32"].
  endpoint_public_access = true

  # Declared explicitly so networking add-ons are ready before nodes join
  addons = {
    coredns                = {}
    eks-pod-identity-agent = { before_compute = true }
    kube-proxy             = {}
    vpc-cni                = { before_compute = true }
  }

  eks_managed_node_groups = {
  node_group = {
    instance_types = ["t3.small"]  
    min_size       = 2
    max_size       = 6
    desired_size   = 2
  }
}

  tags = {
    cluster = "demo"
  }
}