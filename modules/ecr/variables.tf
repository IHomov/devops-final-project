variable "repository_name" {
  type        = string
  description = "Назва ECR-репозиторію"
}

variable "scan_on_push" {
  type        = bool
  default     = true
  description = "Сканування образів при push"
}

variable "tags" {
  type    = map(string)
  default = {}
}
