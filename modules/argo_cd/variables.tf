variable "cluster_name" {
  type = string
}

variable "cluster_endpoint" {
  type = string
}

variable "cluster_ca_certificate" {
  type = string
}

variable "aws_region" {
  type    = string
  default = "eu-central-1"
}

variable "namespace" {
  type    = string
  default = "argocd"
}

variable "chart_version" {
  type    = string
  default = "7.7.12"
}

variable "repo_url" {
  type        = string
  description = "URL Git-репозиторію для Argo CD Application"
}

variable "target_revision" {
  type    = string
  default = "final-project"
}

variable "app_path" {
  type    = string
  default = "Project/charts/django-app"
}
