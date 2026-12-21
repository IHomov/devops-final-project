resource "kubernetes_namespace" "argocd" {
  metadata {
    name = var.namespace
  }
}

resource "helm_release" "argocd" {
  name             = "argo-cd"
  repository       = "https://argoproj.github.io/argo-helm"
  chart            = "argo-cd"
  version          = var.chart_version != "" ? var.chart_version : null
  namespace        = kubernetes_namespace.argocd.metadata[0].name
  create_namespace = false

  values = [
    file("${path.module}/values.yaml")
  ]
}


resource "helm_release" "argocd_apps" {
  name       = "argocd-apps"
  chart      = "${path.module}/charts"
  namespace  = kubernetes_namespace.argocd.metadata[0].name
  depends_on = [helm_release.argocd]

  set {
    name  = "repository.url"
    value = var.repo_url
  }
  set {
    name  = "repo.url"
    value = var.repo_url
  }

  set {
    name  = "app.targetRevision"
    value = var.target_revision
  }

  set {
    name  = "app.path"
    value = var.app_path
  }
}


