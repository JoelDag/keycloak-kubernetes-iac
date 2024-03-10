# provider "keycloak" {
#   client_id     = "admin-cli"
#   username      = "admin"
#   password      = "admin"
#   url           = "https://site.example.org"
#   # Prevent the provider from initializing immediately
#   initial_login = false
#   client_timeout = 120
# }



# Configure your Keycloak realm
resource "keycloak_realm" "example_realm" {
  provider = keycloak


  realm   = "example-site"
  enabled = true
}

resource "keycloak_openid_client" "openstack_client" {
  realm_id = keycloak_realm.example_realm.id
  client_id = "openstack"
  name = "Openstack Client"
  enabled = true
  client_authenticator_type = "client-secret"
  valid_redirect_uris = ["https://203.0.113.41:5000/v3/OS-FEDERATION/identity_providers/oidc-idp/protocols/openid/auth"]
  web_origins = ["https://203.0.113.41:5000"]
  implicit_flow_enabled = true
  standard_flow_enabled = true
  access_type = "CONFIDENTIAL" 
}