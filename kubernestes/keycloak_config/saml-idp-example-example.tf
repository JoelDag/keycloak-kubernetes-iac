resource "keycloak_saml_identity_provider" "example_site_idp_saml_provider" {
    realm = keycloak_realm.example_realm.id
    alias = "idp-example-site"
    display_name = "IdP University site"

    entity_id                  = "https://site.example.org/realms/example-site"
    single_sign_on_service_url = "https://site.example.org/idp/profile/SAML2/POST/SSO"
    single_logout_service_url  = "https://site.example.org/idp/profile/SAML2/POST/SLO"
    #provider_id                = "https://idp-example-site.deshibboleth/idp/"

    backchannel_supported      = true
    post_binding_response      = true
    post_binding_logout        = true
    post_binding_authn_request = true
    store_token                = false
    trust_email                = true
    force_authn                = true

    want_assertions_signed     = true
    want_assertions_encrypted  = true
    validate_signature         = true
    signature_algorithm        = "RSA_SHA256"
    signing_certificate        = var.example_site_saml_idp_signing_certificate
    xml_sign_key_info_key_name_transformer = "KEY_ID"
}