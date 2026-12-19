output "namespace" {
  value = kubernetes_namespace.jenkins.metadata[0].name
}

output "service_name" {
  value = "jenkins"
}

output "port_forward_command" {
  value = "kubectl port-forward svc/jenkins 8080:8080 -n ${var.namespace}"
}
