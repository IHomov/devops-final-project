resource "kubernetes_namespace" "jenkins" {
  metadata {
    name = var.namespace
  }
}
resource "helm_release" "jenkins" {
  name             = "jenkins"
  repository       = "https://charts.jenkins.io"
  chart            = "jenkins"
  version          = var.chart_version != "" ? var.chart_version : null
  namespace        = kubernetes_namespace.jenkins.metadata[0].name
  create_namespace = false

  values = [
    var.values_file != "" ? file(var.values_file) : file("${path.module}/values.yaml"),
    yamlencode({
      serviceAccount = var.jenkins_role_arn != "" ? {
        annotations = {
          "eks.amazonaws.com/role-arn" = var.jenkins_role_arn
        }
      } : {}
      controller = {
        admin = {
          password = var.admin_password
        }
        JCasC = {
          enabled       = true
          defaultConfig = true
          configScripts = {
            credentials = <<-EOT
              credentials:
                system:
                  domainCredentials:
                    - credentials:
                        - string:
                            scope: GLOBAL
                            id: "github-token"
                            description: "GitHub token for Jenkins"
                            secret: "${var.github_token}"
            EOT
          }
        }
      }
    })
  ]

  timeout = 600
}
