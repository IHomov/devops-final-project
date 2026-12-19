resource "helm_release" "jenkins" {
  name             = "jenkins"
  repository       = "https://charts.jenkins.io"
  chart            = "jenkins"
  version          = var.chart_version
  namespace        = kubernetes_namespace.jenkins.metadata[0].name
  create_namespace = false

  values = [
    var.values_file != "" ? file(var.values_file) : file("${path.module}/values.yaml"),
    yamlencode({
      controller = {
        adminPassword = var.admin_password
      }
    })
  ]

  timeout = 600
}
