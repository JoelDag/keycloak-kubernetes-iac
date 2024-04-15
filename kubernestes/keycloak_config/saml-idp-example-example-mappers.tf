resource "keycloak_attribute_importer_identity_provider_mapper" "example_site_idp_email_mapper" {
  realm                   = keycloak_realm.example_realm.id
  name                    = "email-attribute-importer"
  identity_provider_alias = keycloak_saml_identity_provider.example_site_idp_saml_provider.alias
  attribute_name          = "eduPersonPrincipalName"
  user_attribute          = "email"

  extra_config = {
    syncMode = "INHERIT"
  }
}

resource "keycloak_attribute_importer_identity_provider_mapper" "example_site_idp_lastName_mapper" {
  realm                   = keycloak_realm.example_realm.id
  name                    = "lastName-attribute-importer"
  identity_provider_alias = keycloak_saml_identity_provider.example_site_idp_saml_provider.alias
  attribute_name          = "sn"
  user_attribute          = "lastName"

  extra_config = {
    syncMode = "INHERIT"
  }
}

resource "keycloak_attribute_importer_identity_provider_mapper" "example_site_idp_userName_mapper" {
  realm                   = keycloak_realm.example_realm.id
  name                    = "userName-attribute-importer"
  identity_provider_alias = keycloak_saml_identity_provider.example_site_idp_saml_provider.alias
  attribute_name          = "uid"
  user_attribute          = "username"

  extra_config = {
    syncMode = "INHERIT"
  }
}

resource "keycloak_attribute_importer_identity_provider_mapper" "example_site_idp_firstName_mapper" {
  realm                   = keycloak_realm.example_realm.id
  name                    = "firstName-attribute-importer"
  identity_provider_alias = keycloak_saml_identity_provider.example_site_idp_saml_provider.alias
  attribute_name          = "givenName"
  user_attribute          = "firstName"

  extra_config = {
    syncMode = "INHERIT"
  }
}

#Role Mapper for different roles
resource "keycloak_attribute_to_role_identity_provider_mapper" "realm_saml_example_site_idp_role_mapper_student" {
  realm                   = keycloak_realm.example_realm.id
  identity_provider_alias = keycloak_saml_identity_provider.example_site_idp_saml_provider.alias
  name                    = "example-site-student_mapper"
  role                    = keycloak_role.example-site-student.name
  attribute_name          = "eduPersonScopedAffiliation"
  attribute_value         = "contact@example.invalid"

  extra_config = {
    syncMode = "INHERIT"
  }
}

resource "keycloak_attribute_to_role_identity_provider_mapper" "realm_saml_example_site_idp_role_mapper_lecturer" {
  realm                   = keycloak_realm.example_realm.id
  identity_provider_alias = keycloak_saml_identity_provider.example_site_idp_saml_provider.alias
  name                    = "example-site-lecturer_mapper"
  role                    = keycloak_role.example-site-lecturer.name
  attribute_name          = "eduPersonScopedAffiliation"
  attribute_value         = "contact@example.invalid"

  extra_config = {
    syncMode = "INHERIT"
  }
}

resource "keycloak_attribute_to_role_identity_provider_mapper" "realm_saml_example_site_idp_role_mapper_staff" {
  realm                   = keycloak_realm.example_realm.id
  identity_provider_alias = keycloak_saml_identity_provider.example_site_idp_saml_provider.alias
  name                    = "example-site-staff_mapper"
  role                    = keycloak_role.example-site-staff.name
  attribute_name          = "eduPersonScopedAffiliation"
  attribute_value         = "@site.example.org"

  extra_config = {
    syncMode = "INHERIT"
  }
}