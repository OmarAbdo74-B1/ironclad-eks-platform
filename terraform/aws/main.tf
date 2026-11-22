locals {
  cluster_name = "${var.project}-eks"
}

module "vpc" {
  source       = "../modules/vpc"
  name         = var.project
  cluster_name = local.cluster_name
  nat_mode     = var.nat_mode
}

module "eks" {
  source              = "../modules/eks"
  cluster_name        = local.cluster_name
  cluster_version     = var.cluster_version
  subnet_ids          = module.vpc.private_subnet_ids
  public_access_cidrs = var.cluster_public_access_cidrs
  node_instance_types = var.node_instance_types
  node_capacity_type  = var.node_capacity_type
  node_desired_size   = var.node_desired_size

  depends_on = [module.vpc]
}

module "alb_controller" {
  source            = "../modules/alb-controller"
  cluster_name      = local.cluster_name
  oidc_provider_arn = module.eks.oidc_provider_arn
  oidc_provider_url = module.eks.oidc_provider_url
}

module "velero" {
  source            = "../modules/velero"
  name              = var.project
  oidc_provider_arn = module.eks.oidc_provider_arn
  oidc_provider_url = module.eks.oidc_provider_url
}

module "waf" {
  source = "../modules/waf"
  count  = var.enable_waf ? 1 : 0
  name   = var.project
}

module "rds" {
  source                     = "../modules/rds"
  count                      = var.enable_rds ? 1 : 0
  name                       = var.project
  vpc_id                     = module.vpc.vpc_id
  subnet_ids                 = module.vpc.isolated_subnet_ids
  allowed_security_group_ids = [module.eks.cluster_security_group_id]
}
