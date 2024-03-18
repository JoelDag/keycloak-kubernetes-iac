variable "keycloak_externalDatabase_host" {
  description = "Adress of PostgreSQL host"
  type = string
}

variable "keycloak_realm_name" {
  description = "Name of PostgreSQL user"
  type = string
  default = "keycloak"
}