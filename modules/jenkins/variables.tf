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
  default = "jenkins"
}

variable "chart_version" {
  type    = string
  default = "5.8.0"
}

variable "admin_password" {
  type      = string
  default   = "ChangeMe123!"
  sensitive = true
}

variable "values_file" {
  type    = string
  default = ""
}

variable "jenkins_role_arn" {
  type    = string
  default = ""
}

variable "github_token" {
  type      = string
  default   = ""
  sensitive = true
}

