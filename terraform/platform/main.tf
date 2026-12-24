variable "kubeconfig" { type = string }
variable "hostname" {
  type = string
  validation {
    condition     = can(regex("^[a-z0-9-]+(\\.[a-z0-9-]+)+$", var.hostname))
    error_message = "Use a DNS hostname without scheme, wildcard or port."
  }
}
variable "database" {
  type = object({
    host     = string
    port     = optional(number, 5432)
    user     = optional(string, "keycloak")
    name     = optional(string, "keycloak")
    caSecret = optional(string, "postgres-ca")
  })
  validation {
    condition     = can(regex("^[a-zA-Z0-9.-]+$", var.database.host)) && can(regex("^[a-zA-Z0-9_]+$", var.database.name))
    error_message = "Supply a database host and name without URL options."
  }
}
variable "issuer" { type = string }
variable "namespace" {
  type    = string
  default = "identity"
}
variable "ingress_namespace" {
  type    = string
  default = "kube-system"
}
variable "bootstrap" {
  type    = bool
  default = false
}
variable "install_cert_manager" {
  type    = bool
  default = false
}
provider "helm" {
  kubernetes = { config_path = pathexpand(var.kubeconfig) }
}
resource "helm_release" "certificates" {
  count            = var.install_cert_manager ? 1 : 0
  name             = "cert-manager"
  repository       = "https://charts.jetstack.io"
  chart            = "cert-manager"
  version          = "v1.22.0"
  namespace        = "cert-manager"
  create_namespace = true
  values           = [yamlencode({ crds = { enabled = true } })]
  wait             = true
  lifecycle { prevent_destroy = true }
}
resource "helm_release" "sso" {
  depends_on = [helm_release.certificates]
  name       = "sso"
  namespace  = var.namespace
  chart      = "${path.module}/../../charts/sso"
  wait       = true
  timeout    = 900
  values = [yamlencode({
    hostname         = var.hostname
    database         = var.database
    issuer           = var.issuer
    ingressNamespace = var.ingress_namespace
    bootstrap        = var.bootstrap
    chartRevision    = sha256(join("", [for f in sort(tolist(fileset("${path.module}/../../charts/sso", "**"))) : filesha256("${path.module}/../../charts/sso/${f}")]))
  })]
}
