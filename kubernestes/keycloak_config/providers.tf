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
  client_timeout = 120
}