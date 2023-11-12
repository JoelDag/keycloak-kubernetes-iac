resource "kubernetes_namespace" "keycloak" {
  metadata {
    name = "keycloak"
  }
}

resource "helm_release" "keycloak" {
  depends_on = [kubernetes_namespace.keycloak, helm_release.nginx-ingress-controller, helm_release.cert-manager]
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
    value = "203.0.113.6"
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
    value = var.db_password
  }
  set {
    name  = "externalDatabase.database"
    value = "keycloak"
  }

}

variable "db_password" {
  description = "Database database password for keycloak user, must be the same like decared in ansible/vars/posgresql.yml"
  type        = string
  sensitive   = true
}
