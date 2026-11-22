output "region" {
  value = var.region
}

output "cluster_name" {
  value = module.eks.cluster_name
}

output "kubeconfig_command" {
  value = "aws eks update-kubeconfig --region ${var.region} --name ${module.eks.cluster_name}"
}

output "vpc_id" {
  value = module.vpc.vpc_id
}

output "public_subnet_cidrs" {
  value = module.vpc.public_subnet_cidrs
}

output "alb_controller_role_arn" {
  value = module.alb_controller.role_arn
}

output "velero_bucket" {
  value = module.velero.bucket
}

output "velero_role_arn" {
  value = module.velero.role_arn
}

output "waf_web_acl_arn" {
  value = var.enable_waf ? module.waf[0].web_acl_arn : null
}

output "rds_endpoint" {
  value = var.enable_rds ? module.rds[0].endpoint : null
}

output "rds_password_ssm_parameter" {
  value = var.enable_rds ? module.rds[0].password_ssm_parameter : null
}
