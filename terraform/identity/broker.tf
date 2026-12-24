variable "saml" {
  description = "Optional SAML metadata and the one upstream entitlement that grants membership."
  type = object({
    sso_url             = string
    signing_certificate = string
    attribute           = string
    value               = string
  })
  default = null
  validation {
    condition     = var.saml == null ? true : (startswith(var.saml.sso_url, "https://") && alltrue([for s in [var.saml.signing_certificate, var.saml.attribute, var.saml.value] : length(trimspace(s)) > 0]))
    error_message = "Use HTTPS and supply the trusted IdP certificate, attribute and exact entitlement."
  }
}
resource "keycloak_saml_identity_provider" "upstream" {
  count                      = var.saml == null ? 0 : 1
  realm                      = keycloak_realm.access.id
  alias                      = "upstream"
  entity_id                  = "${var.url}/realms/${var.realm}"
  single_sign_on_service_url = var.saml.sso_url
  signing_certificate        = var.saml.signing_certificate
  validate_signature         = true
  want_assertions_signed     = true
  signature_algorithm        = "RSA_SHA256"
  trust_email                = false
  store_token                = false
  sync_mode                  = "FORCE"
}
resource "keycloak_attribute_to_role_identity_provider_mapper" "member" {
  count                   = var.saml == null ? 0 : 1
  realm                   = keycloak_realm.access.id
  identity_provider_alias = keycloak_saml_identity_provider.upstream[0].alias
  name                    = "approved-members"
  attribute_name          = var.saml.attribute
  attribute_value         = var.saml.value
  role                    = keycloak_role.member.name
  extra_config            = { syncMode = "FORCE" }
}
