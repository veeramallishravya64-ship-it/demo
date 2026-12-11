
variable "vm_name" {
  description = "Name of the virtual machine"
  type        = string
}

variable "machine_type" {
  description = "GCP VM machine type"
  type        = string
}

variable "zone" {
  description = "GCP VM zone"
  type        = string
}
