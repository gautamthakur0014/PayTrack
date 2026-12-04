output "nat_public_ips" {
  value = module.platform.nat_public_ips
}

output "secret_name" {
  value = module.platform.secret_name
}

output "kubeconfig_command" {
  value = module.platform.kubeconfig_command
}
