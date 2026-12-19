# Django on AWS EKS (Terraform + Helm + Argo CD)

Фінальний DevOps-проєкт: розгортання Django-застосунку в кластері AWS EKS із модульною інфраструктурою на Terraform, CI у Jenkins та GitOps-доставкою через Argo CD.

## Структура репозиторію
- `terraform/` (або поточна коренева IaC-директорія) — модулі `s3-backend`, `vpc`, `ecr`, `rds`, `eks`, `jenkins`, `argo_cd`
- `charts/django-app/` — Helm-чарт застосунку (`Deployment`, `Service`, `ConfigMap`, `HPA`)
- `django/` — вихідний код, `Dockerfile` та healthcheck (`/health/`)

## Локальна перевірка (без AWS)
```powershell
terraform fmt -recursive
terraform validate
helm lint .\charts\django-app
helm template django-app .\charts\django-app --set image.tag=local
