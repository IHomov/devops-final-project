resource "helm_release" "argocd_apps" {
  name       = "argocd-apps"
  chart      = "${path.module}/charts"
  namespace  = kubernetes_namespace.argocd.metadata[0].name
  depends_on = [helm_release.argocd]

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
