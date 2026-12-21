variable "aws_region" {
  type    = string
  default = "eu-central-1"
}

variable "db_name" {
  type        = string
  description = "Назва бази даних PostgreSQL"
  default     = "appdb"
}

variable "db_username" {
  type        = string
  description = "Майстер-користувач RDS"
  default     = "postgres"
}

variable "db_password" {
  type        = string
  description = "Пароль майстер-користувача RDS"
  sensitive   = true
}

variable "db_instance_class" {
  type        = string
  description = "Клас інстансу RDS"
  default     = "db.t3.micro"
}

variable "db_allocated_storage" {
  type        = number
  description = "Початковий розмір диска RDS (ГБ)"
  default     = 20
}

variable "db_engine_version" {
  type        = string
  description = "Версія PostgreSQL для RDS"
  default     = "16.16"
}

variable "project_name" {
  type        = string
  description = "Назва проєкту"
  default     = "django-eks"
}

variable "vpc_cidr" {
  type        = string
  description = "CIDR-блок VPC"
  default     = "10.0.0.0/16"
}

variable "azs" {
  type        = list(string)
  description = "Зони доступності"
  default     = ["eu-central-1a", "eu-central-1b"]
}

variable "public_subnet_cidrs" {
  type        = list(string)
  description = "CIDR-блоки публічних підмереж"
  default     = ["10.0.1.0/24", "10.0.2.0/24"]
}

variable "private_subnet_cidrs" {
  type        = list(string)
  description = "CIDR-блоки приватних підмереж"
  default     = ["10.0.11.0/24", "10.0.12.0/24"]
}

variable "ecr_repository_name" {
  type        = string
  description = "Назва репозиторію ECR"
  default     = "django-app"
}
variable "cluster_name" {
  type        = string
  description = "Назва EKS-кластера"
  default     = "django-eks-cluster"
}

variable "cluster_version" {
  type        = string
  description = "Версія Kubernetes для EKS"
  default     = "1.36"
}

variable "eks_node_instance_types" {
  type        = list(string)
  description = "Типи EC2-інстансів для node group"
  default     = ["t3.medium"]
}

variable "eks_node_desired_size" {
  type        = number
  description = "Бажана кількість нод"
  default     = 2
}

variable "eks_node_min_size" {
  type        = number
  description = "Мінімальна кількість нод"
  default     = 1
}

variable "eks_node_max_size" {
  type        = number
  description = "Максимальна кількість нод"
  default     = 3
}

variable "jenkins_namespace" {
  type        = string
  description = "Namespace для Jenkins"
  default     = "jenkins"
}

variable "jenkins_chart_version" {
  type        = string
  description = "Версія Helm-чарту Jenkins"
  default     = ""
}

variable "jenkins_admin_password" {
  type        = string
  description = "Пароль адміністратора Jenkins"
  sensitive   = true
}

variable "jenkins_values_file" {
  type        = string
  description = "Шлях до values-файлу Jenkins"
  default     = ""
}

variable "jenkins_role_arn" {
  type        = string
  description = "IAM Role ARN для Jenkins (IRSA)"
  default     = ""
}

variable "github_token" {
  type        = string
  description = "GitHub токен для Jenkins"
  sensitive   = true
  default     = ""
}

variable "argocd_namespace" {
  type        = string
  description = "Namespace для Argo CD"
  default     = "argocd"
}

variable "argocd_chart_version" {
  type        = string
  description = "Версія Helm-чарту Argo CD"
  default     = ""
}

variable "argocd_repo_url" {
  type        = string
  description = "URL Git-репозиторію для Argo CD"
  default     = ""
}

variable "argocd_target_revision" {
  type        = string
  description = "Гілка або тег для Argo CD"
  default     = "final-project"
}

variable "argocd_app_path" {
  type        = string
  description = "Шлях до маніфестів/чарту в репозиторії"
  default     = "charts/django-app"
}

variable "app_path" {
  type    = string
  default = "charts/django-app"
}

variable "grafana_admin_password" {
  type      = string
  sensitive = true
}

variable "tfstate_bucket_name" {
  type        = string
  description = "Назва S3-бакета для Terraform state"
  default     = ""
}

variable "tfstate_lock_table_name" {
  type        = string
  description = "Назва DynamoDB-таблиці для блокування state"
  default     = ""
}

variable "tags" {
  type        = map(string)
  description = "Теги для ресурсів"
  default = {
    Project = "django-eks"
  }
}
