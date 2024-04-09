variable "keycloak_realm_name" {
  description = "Name of PostgreSQL user"
  type = string
  default = "example-site"
}

variable "oidc_client_id" {
  description = "OpenID Client-ID for Openstack client in keycloak"
  type = string
  default = "openstack"
}

variable "oidc_client_name" {
  description = "OpenID Client-Name for Openstack client in keycloak"
  type = string
  default = "Openstack"
}

variable "oidc_client_valid_redirect_uris" {
  description = "List of valid redirect URIs for Openstack SSO"
  type        = list(string)
  default     = []
}

variable "oidc_client_web_origins" {
  description = "List of web origins for Openstack client"
  type        = list(string)
  default     = []
}

variable "oidc_client_client_authenticator_type" {
  description = "OpenID Client Authenticator Type for Openstack client"
  type = string
  default = "client-secret"
}

variable "example_site_saml_idp_signing_certificate" {
  description = "The publicly accessible certificate of idp in PEM format that must be used to check for signatures. Multiple certificates can be entered, separated by comma (,)."
  type = string
}

variable "master_admin_username" {
  description = "Username of the admin user which will be created in master realm "
  type = string
}

variable "master_admin_firstname" {
  description = "Firstname of the admin user which will be created in master realm "
  type = string
}

variable "master_admin_lastname" {
  description = "Lastname of the admin user which will be created in master realm "
  type = string
}

variable "master_admin_password" {
  description = "Password of the admin user which will be created in master realm "
  type = string
}