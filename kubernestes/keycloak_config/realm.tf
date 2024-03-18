# Configure your Keycloak realm
resource "keycloak_realm" "example_realm" {
  provider = keycloak
  realm   = var.keycloak_realm_name
  enabled = true
}

resource "keycloak_openid_client" "openstack_client" {
  realm_id = keycloak_realm.example_realm.id
  client_id = var.oidc_client_id
  name = var.oidc_client_name
  enabled = true
  client_authenticator_type = var.oidc_client_client_authenticator_type
  valid_redirect_uris = var.oidc_client_valid_redirect_uris
  web_origins = var.oidc_client_web_origins
  implicit_flow_enabled = true
  standard_flow_enabled = true
  access_type = "CONFIDENTIAL"
}