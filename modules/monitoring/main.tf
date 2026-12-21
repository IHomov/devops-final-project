resource "kubernetes_namespace_v1" "monitoring" {
  metadata {
    name = "monitoring"
  }
}

resource "helm_release" "kube_prometheus_stack" {
  name             = "monitoring"
  repository       = "https://prometheus-community.github.io/helm-charts"
  chart            = "kube-prometheus-stack"
  namespace        = kubernetes_namespace_v1.monitoring.metadata[0].name
  create_namespace = false
  wait             = false
  timeout          = 600

  values = [
    yamlencode({
      grafana = {
        adminPassword = var.grafana_admin_password
      }
    })
  ]

  depends_on = [kubernetes_namespace_v1.monitoring]
}
