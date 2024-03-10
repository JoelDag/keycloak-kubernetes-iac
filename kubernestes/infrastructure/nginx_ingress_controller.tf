resource "kubernetes_namespace" "nginx-ingress" {
  metadata {
    name = "nginx-ingress"
  }
}

resource "helm_release" "nginx-ingress-controller" {
  depends_on = [kubernetes_namespace.nginx-ingress]
  name       = "nginx-ingress-controller"
  namespace  = "nginx-ingress"
  repository = "https://kubernetes.github.io/ingress-nginx"
  chart      = "ingress-nginx"

  set {
    name  = "controller.service.type"
    value = "NodePort"
  }
  set {
    name  = "controller.service.nodePorts.http"
    value = "32080"
  }
  set {
    name  = "controller.service.nodePorts.https"
    value = "32443"
  }
  set {
    name  = "controller.service.nodePorts.tcp.8080"
    value = "32808"
  }
  set {
    name  = "controller.nodeSelector.ingressc"
    value = "this"
  }
  set {
    name  = "controller.config.use-forwarded-headers"
    value = "true"
  }
  set {
    name  = "controller.config.forwarded-for-header"
    value = "X-Forwarded-For"
  }
}
