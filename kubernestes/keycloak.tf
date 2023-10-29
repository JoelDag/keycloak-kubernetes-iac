resource "kubernetes_namespace" "keycloak" {
  metadata {
    name = "keycloak"
  }
}

resource "helm_release" "keycloak" {
  depends_on = [kubernetes_namespace.keycloak]
  name       = "keycloak"
  namespace  = "keycloak"
  repository = "https://charts.bitnami.com/bitnami"
  chart      = "keycloak"

  set {
    name  = "image.debug"
    value = "true"
  }
  set {
    name  = "logging.level"
    value = "ALL"
  }
  set {
    name  = "auth.adminPassword"
    value = "admin"
  }
  set {
    name  = "auth.adminUser"
    value = "admin"
  }
  set {
    name  = "postgresql.enabled"
    value = "false"
  }
  set {
    name  = "externalDatabase.host"
    value = "203.0.113.5"
  }
  set {
    name  = "externalDatabase.port"
    value = "5432"
  }
  set {
    name  = "externalDatabase.user"
    value = "keycloak"
  }
  set {
    name  = "externalDatabase.password"
    value = "bitnami"
  }
  set {
    name  = "externalDatabase.database"
    value = "keycloak"
  }

}
