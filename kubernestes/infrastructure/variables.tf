variable "db_password" {
  description = "Database database password for keycloak user, must be the same like declared in ansible/vars/posgresql.yml"
  type        = string
  sensitive   = true
}

variable "keycloak_ing_hostname" {
  description = "Hostname for Keycloak ingress"
  type        = string
  sensitive   = true
}

variable "keycloak_admin_user" {
  description = "Admin user for the Keycloak instance"
  type        = string
  default     = "admin"
}

variable "keycloak_admin_password" {
  description = "Admin password for the Keycloak instance"
  type        = string
  sensitive   = true
}

variable "keycloak_externalDatabase_host" {
  description = "Adress of PostgreSQL host"
  type = string
}

variable "keycloak_externalDatabase_user" {
  description = "Name of PostgreSQL user"
  type = string
  default = "keycloak"
}

variable "keycloak_externalDatabase_database" {
  description = "Name of PostgreSQL database"
  type = string
  default = "keycloak"
}

variable "keycloak_externalDatabase_port" {
  description = "Port of PostgreSQL Database"
  type = string
  default = "keycloak"
}