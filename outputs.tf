
output "vm_name" {
  value = module.compute_instance.vm_name
}

output "vm_zone" {
  value = module.compute_instance.vm_zone
}

output "vm_machine_type" {
  value = module.compute_instance.vm_machine_type
}

output "vm_external_ip" {
  value = module.compute_instance.vm_external_ip
}
output "environment" {
  description = "Current Terraform workspace"
  value       = local.environment
}