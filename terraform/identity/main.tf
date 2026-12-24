variable "url" {
  type = string
  validation {
    condition     = can(regex("^https://[a-zA-Z0-9.-]+(:[0-9]+)?$", var.url))
    error_message = "Use an HTTPS origin without a path."
  }
}
variable "ca_file" {
  type    = string
  default = null
}
variable "realm" {
  type    = string
  default = "access"
}
variable "client" {
  type    = string
  default = "portal"
}
variable "redirect_uris" {
  type    = list(string)
  default = []
  validation {
    condition     = alltrue([for u in var.redirect_uris : can(regex("^https://[a-zA-Z0-9.-]+(:[0-9]+)?/[^*]*$", u))])
    error_message = "Provide exact HTTPS callbacks without wildcards."
  }
}
variable "demo_password" {
  type      = string
  sensitive = true
  default   = null
}
locals {
  demo = var.url == "https://127.0.0.1:8443"
}
provider "keycloak" {
  url                 = var.url
  root_ca_certificate = var.ca_file == null ? null : file(var.ca_file)
}
resource "keycloak_realm" "access" {
  realm                = var.realm
  enabled              = true
  ssl_required         = "all"
  registration_allowed = false
  security_defenses {
    brute_force_detection {
      max_login_failures     = 5
      wait_increment_seconds = 60
      permanent_lockout      = false
    }
  }
}
resource "keycloak_openid_client" "portal" {
  realm_id                     = keycloak_realm.access.id
  client_id                    = var.client
  access_type                  = local.demo ? "PUBLIC" : "CONFIDENTIAL"
  standard_flow_enabled        = !local.demo
  implicit_flow_enabled        = false
  direct_access_grants_enabled = local.demo
  valid_redirect_uris          = var.redirect_uris
  lifecycle {
    precondition {
      condition     = local.demo ? var.demo_password != null : length(var.redirect_uris) > 0
      error_message = "Supply callbacks, or a generated password for the loopback test."
    }
  }
}
resource "keycloak_role" "member" {
  realm_id = keycloak_realm.access.id
  name     = "member"
}
resource "keycloak_group" "members" {
  realm_id = keycloak_realm.access.id
  name     = "members"
}
resource "keycloak_group_roles" "members" {
  realm_id = keycloak_realm.access.id
  group_id = keycloak_group.members.id
  role_ids = [keycloak_role.member.id]
}
resource "keycloak_user" "demo" {
  count          = local.demo ? 1 : 0
  realm_id       = keycloak_realm.access.id
  username       = "demo"
  first_name     = "Demo"
  last_name      = "User"
  email          = "demo@example.org"
  email_verified = true
  enabled        = true
  initial_password {
    value     = var.demo_password
    temporary = false
  }
}
resource "keycloak_user_groups" "demo" {
  count     = local.demo ? 1 : 0
  realm_id  = keycloak_realm.access.id
  user_id   = keycloak_user.demo[0].id
  group_ids = [keycloak_group.members.id]
}
