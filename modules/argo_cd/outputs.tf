output "namespace" {
  value = kubernetes_namespace.argocd.metadata[0].name
}

output "port_forward_command" {
  value = "kubectl port-forward svc/argocd-server 8081:443 -n ${var.namespace}"
}
