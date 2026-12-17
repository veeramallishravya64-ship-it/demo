
provider "google" {
  project = var.project_id
  zone    = var.zone
}
locals {
  environment = terraform.workspace
}

module "compute_instance" {
  source = "./modules/compute-instance"

  vm_name      = var.vm_name
  machine_type = var.machine_type
  zone         = var.zone
}

moved {
  from = google_compute_instance.my_vm
  to   = module.compute_instance.google_compute_instance.my_vm
}
terraform {
  backend "gcs" {
    bucket = "project-7dc1a6da-0faa-42da-8d1-tfstate"
    prefix = "gcp-vm"
  }
}