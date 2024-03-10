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
  set {
    name  = "production"
    value = "true"
  }
  ## ingress
  set {
    name = "ingress.hostname"
    value = "site.example.org"
  }
  set {
    name  = "ingress.annotations.kubernetes\\.io/ingress\\.class"
    value = "nginx"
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
  set {
    name  = "keycloak.extraArgs"
    value = "-Dkeycloak.import=/configs/example-realm.json"
  }
  # values = [
  #   <<-EOF
  #   extraEnvVars:
  #     - name: KEYCLOAK_IMPORT
  #       value: "/opt/bitnami/keycloak/data/import/example-realm.json"
  #   extraVolumes:
  #     - name: realm-volume
  #       configMap:
  #         name: example-realm-config
  #   extraVolumeMounts:
  #     - name: realm-volume
  #       mountPath: "/opt/bitnami/keycloak/data/import"
  #   EOF
  # ]
}

variable "db_password" {
  description = "Database database password for keycloak user, must be the same like decared in ansible/vars/posgresql.yml"
  type        = string
  sensitive   = true
}
