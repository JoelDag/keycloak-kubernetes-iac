resource "keycloak_role" "example-site-student" {
  realm_id = keycloak_realm.example_realm.id
  name     = "example_site_student"
}

resource "keycloak_role" "example-site-lecturer" {
  realm_id = keycloak_realm.example_realm.id
  name     = "example_site_lecturer"
}

resource "keycloak_role" "example-site-staff" {
  realm_id = keycloak_realm.example_realm.id
  name     = "example_site_staff"
}

resource "keycloak_role" "example-site-admin" {
  realm_id = keycloak_realm.example_realm.id
  name     = "example_site_admin"
}
