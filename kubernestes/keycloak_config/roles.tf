resource "keycloak_role" "student" {
  realm_id = keycloak_realm.example_realm.id
  name     = "example_site_student"
}

resource "keycloak_role" "lecturer" {
  realm_id = keycloak_realm.example_realm.id
  name     = "example_site_lecturer"
}

resource "keycloak_role" "staff" {
  realm_id = keycloak_realm.example_realm.id
  name     = "example_site_staff"
}

resource "keycloak_role" "admin" {
  realm_id = keycloak_realm.example_realm.id
  name     = "example_site_admin"
}
