
output "vm_name" {
  value = google_compute_instance.my_vm.name
}

output "vm_zone" {
  value = google_compute_instance.my_vm.zone
}

output "vm_machine_type" {
  value = google_compute_instance.my_vm.machine_type
}

output "vm_external_ip" {
  value = google_compute_instance.my_vm.network_interface[0].access_config[0].nat_ip
}
