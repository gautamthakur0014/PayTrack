output "cluster_name" {
  value = module.eks.cluster_name
}
output "cluster_endpoint" {
  value = module.eks.cluster_endpoint
}
output "cluster_ca" {
  value = module.eks.cluster_certificate_authority_data
}

output "nat_public_ips" {
  value = module.vpc.nat_public_ips
}

output "secret_name" {
  value = aws_secretsmanager_secret.server.name
}

output "kubeconfig_command" {
  value = "aws eks update-kubeconfig --name ${module.eks.cluster_name} --region ${var.region}"
}

output "certificate_arn" {
  value = aws_acm_certificate_validation.app.certificate_arn
}
