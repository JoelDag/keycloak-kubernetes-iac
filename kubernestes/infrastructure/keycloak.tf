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
    value = var.keycloak_admin_password
  }
  set {
    name  = "auth.adminUser"
    value = var.keycloak_admin_user
  }
  set {
    name  = "postgresql.enabled"
    value = "false"
  }
  set {
    name  = "externalDatabase.host"
    value = var.keycloak_externalDatabase_host
  }
  set {
    name  = "externalDatabase.port"
    value = var.keycloak_externalDatabase_port
  }
  set {
    name  = "externalDatabase.user"
    value = var.keycloak_externalDatabase_user
  }
  set {
    name  = "externalDatabase.password"
    value = var.db_password
  }
  set {
    name  = "externalDatabase.database"
    value = var.keycloak_externalDatabase_database
  }
  set {
    name  = "production"
    value = "true"
  }
  ## ingress
  set {
    name = "ingress.hostname"
    value = var.keycloak_ing_hostname
  }
  set {
    name  = "ingress.annotations.kubernetes\\.io/ingress\\.class"
    value = "nginx"
  }
  set {
    name  = "ingress.annotations.nginx\\.ingress\\.kubernetes\\.io/proxy-REDACTED-size"
    value = "128k"
  }
  set {
    name  = "ingress.annotations.cert-manager\\.io/cluster-issuer"
    value = "letsencrypt-prod"
  }
  set {
    name = "ingress.ingressClassName"
    value = "nginx"
  }
  set {
    value = "ingress.path"
    name = "/"
  }
  set {
   name = "proxy"
   value = "edge"
  }
  set {
    name = "ingress.enabled"
    value = "true"
  }
}