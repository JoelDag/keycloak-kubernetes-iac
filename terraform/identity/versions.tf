terraform {
  required_version = ">= 1.11, < 2.0"
  required_providers {
    keycloak = {
      source  = "keycloak/keycloak"
      version = "5.12.0"
    }
  }
}
