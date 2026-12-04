output "nat_public_ips" {
  value = module.platform.nat_public_ips
}

output "secret_name" {
  value = module.platform.secret_name
}

# Command to configure kubectl for this cluster.
output "kubeconfig_command" {
  value = module.platform.kubeconfig_command
}
