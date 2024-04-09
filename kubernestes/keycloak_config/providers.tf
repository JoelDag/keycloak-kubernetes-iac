terraform {
  required_version = ">=1.6.2"

  required_providers {
    keycloak = {
      source  = "mrparkers/keycloak"
      version = "4.4.0"
    }
  }
}

provider "keycloak" {
  client_id      = "admin-cli"
\1"REDACTED"
\1"REDACTED"
  url            = "https://site.example.org"
  initial_login  = false
  client_timeout = 60
}

##Admin user
resource "keycloak_user" "admin_user" {
  realm_id = "master"
  username = var.master_admin_username
  email = var.master_admin_username

  first_name = var.master_admin_firstname
  last_name = var.master_admin_lastname
  
  initial_password {
    value     = var.master_admin_password
    temporary = false
  }
}