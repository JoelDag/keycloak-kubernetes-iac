resource "kubernetes_namespace" "demo" {
  metadata {
    name = "demo-app"
  }
}

resource "helm_release" "demo" {
  depends_on = [kubernetes_namespace.demo, helm_release.nginx-ingress-controller, helm_release.cert-manager]
  name       = "demo-app"
  chart      = "helmcharts/test"
}
