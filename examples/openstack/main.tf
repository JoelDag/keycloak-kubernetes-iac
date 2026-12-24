terraform {
  required_version = ">= 1.11, < 2.0"
  required_providers {
    openstack = {
      source  = "terraform-provider-openstack/openstack"
      version = "3.6.0"
    }
  }
}

variable "network_id" { type = string }
variable "image_id" { type = string }
variable "key_pair" { type = string }
variable "prefix" {
  type    = string
  default = "sso-pilot"
}
variable "nodes" {
  type = map(object({
    flavor_id      = string
    security_group = string
  }))
  validation {
    condition     = toset(keys(var.nodes)) == toset(["cluster", "database"])
    error_message = "Specify both cluster and database."
  }
}
resource "openstack_compute_instance_v2" "node" {
  for_each        = var.nodes
  name            = "${var.prefix}-${each.key}"
  image_id        = var.image_id
  flavor_id       = each.value.flavor_id
  key_pair        = var.key_pair
  security_groups = [each.value.security_group]
  network { uuid = var.network_id }
  lifecycle { prevent_destroy = true }
}
output "private_addresses" {
  value = { for name, vm in openstack_compute_instance_v2.node : name => vm.network[0].fixed_ip_v4 }
}
