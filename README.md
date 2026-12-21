# Django on AWS EKS — DevOps Final Project

Фінальний DevOps-проєкт із розгортання Django-застосунку в кластері AWS EKS із використанням модульної інфраструктури Terraform, CI у Jenkins, Helm-чарту та GitOps-доставки через Argo CD.

> **Статус:** конфігурація перевірена локально та проходила хмарну перевірку в регіоні `eu-central-1`. Реальні URI ECR, endpoint RDS та Kubernetes `Secret` підставляються під час розгортання; після фіксації доказів інфраструктура очищається для контролю витрат.

## Архітектура та компоненти

- **Terraform IaC** — модулі `s3-backend`, `vpc`, `ecr`, `rds`, `eks`, `jenkins`, `argo_cd` (з узгодженими провайдерами в корені та `required_providers` у модулях).
- **Helm Chart (`charts/django-app`)** — `Deployment`, `Service`, `ConfigMap`, `HPA` (з `livenessProbe` / `readinessProbe` на `/health/` та підключенням `secretRef`).
- **Django Application (`Django/`)** — код застосунку, `Dockerfile`, `Jenkinsfile`, `docker-compose.yaml`.
- **CI/CD та GitOps** — збірка/пуш образу в ECR через Jenkins і синхронізація стану в кластері через Argo CD (гілка `final-project`).

## Структура репозиторію

```text
Project/
├── main.tf
├── backend.tf
├── outputs.tf
├── .gitignore
├── .gitattributes
├── README.md
├── modules/
│   ├── s3-backend/
│   ├── vpc/
│   ├── ecr/
│   ├── eks/
│   ├── rds/
│   ├── jenkins/
│   └── argo_cd/
├── charts/
│   └── django-app/
│       ├── Chart.yaml
│       ├── values.yaml
│       └── templates/
│           ├── configmap.yaml
│           ├── deployment.yaml
│           ├── service.yaml
│           └── hpa.yaml
└── Django/
    ├── app/
    ├── Dockerfile
    ├── Jenkinsfile
    └── docker-compose.yaml


```
## Локальна перевірка (без AWS)
```powershell
terraform fmt -recursive
terraform validate


helm lint .\charts\django-app
helm template django-app .\charts\django-app `
  --set image.repository=local/django-app `
  --set image.tag=local `
  --set env.DB_HOST=localhost
helm install --dry-run=client --debug django-app .\charts\django-app
```
## Етапи розгортання в AWS
**Ініціалізація та валідація**
```powershell
terraform init
terraform validate
```
**Розгортання інфраструктури**
```powershell
terraform apply
```
**Перевірка стану ресурсів**
```powershell
kubectl get all -n jenkins
kubectl get all -n argocd
kubectl get all -n monitoring
```

**Перевірка доступності (port-forward)**
```powershell
Jenkins: kubectl port-forward svc/jenkins 8080:8080 -n jenkins

Argo CD: kubectl port-forward svc/argocd-server 8081:443 -n argocd

Grafana (моніторинг): kubectl port-forward svc/grafana 3000:80 -n monitoring
```
## Секрети та конфігурація
```powershell
Паролі та ключі(SECRET_KEY, DB_USER, DB_PASSWORD) не комітяться в репозиторій.
У кластері має існувати Secret з іменем із charts/django-app/values.yaml (secretName, за замовчуванням django-app-secret).
```
## Перевірка, GitOps та моніторинг
```powershell
1. CI/CD та GitOps: код у Django/ → збірка образу в ECR (eu-central-1) → оновлення тегу в charts/django-app/values.yaml у гілці final-project → синхронізація в Argo CD (Healthy / Synced) → запуск у EKS (1/1 Running).
2. Конфігурація та перевірка: ConfigMap (django-app-config) і Secret (django-app-secret) → логи Gunicorn → перевірка /health/ (наприклад, через port-forward).

Перевірка подів django-app у кластері EKS (1/1 Running, 0 рестартів).

Стан застосунку django-app в Argo CD (Healthy / Synced, гілка final-project, шлях charts/django-app).
```


![Kubernetes pods django-app running 1/1 in default namespace](assets/image-1.png)

*Перевірка подів `django-app` у кластері EKS (`1/1 Running`, `0` рестартів).*

![Argo CD django-app status Healthy and Synced](assets/image.png)

*Стан застосунку `django-app` в Argo CD (`Healthy` / `Synced`, гілка `final-project`, шлях `charts/django-app`).*

## Моніторинг (CloudWatch, eu-central-1)
```powershell
Метрики інфраструктури (EC2/AutoScaling, RDS, EKS, NAT Gateway) зафіксовані на момент перевірки перед зупинкою/очищенням ресурсів.
```
![alt text](assets/metrics.png)



## Очищення ресурсів (ВАЖЛИВО)

Після перевірки роботи в AWS обов'язково виконайте terraform destroy, щоб уникнути зайвих витрат. Враховуйте, що повне видалення інфраструктури може зачепити S3-бакет і DynamoDB-таблицю для Terraform state, тому перед повторним запуском потрібно буде відновити/перестворити бекенд.

## Передача секретів 

DJANGO_SECRET_KEY передається через змінні оточення / Kubernetes Secret / Argo CD / Jenkins credentials.

## Known Limitations / Обмеження

- **ECR push permissions:** Роль вузлів EKS (`eks_nodes` у `modules/eks/`) має лише права на читання (`ecr_read`), а окрема IAM-роль для Jenkins у Terraform не створюється. Для роботи стадії `Build & Push with Kaniko` у `Django/Jenkinsfile` потрібно передати в `jenkins_role_arn` готову IRSA/IAM-роль із правами на push в ECR (або прив'язати відповідну політику до ролі воркера/ноди).
- **Credentials ID and type sync:** У `Django/Jenkinsfile` та JCasC-конфігурації Jenkins (`modules/jenkins/jenkins.tf`) має бути узгоджений ID облікових даних (зараз у пайплайні вказано `github-pat`, а в JCasC — `github-token`), а сам тип credential має відповідати способу автентифікації (`usernamePassword` для `git clone` / `push` по HTTPS або коректно налаштований токен).
- **GitOps branch push access:** Облікові дані або deploy-ключ, що використовуються на етапі `Update Helm Values in GitOps Repo`, повинні мати права на `push` у цільову гілку GitOps-репозиторію (наприклад, `final-project`).

- **HPA реалізований** у charts/django-app/templates/hpa.yaml, вимкнений за замовчуванням і потребує metrics-server + resources.requests.cpu у Deployment для активації.

## Перший запуск (Bootstrap S3 Backend та міграція state)

Оскільки блок `backend "s3"` у Terraform не приймає змінні або виходи модулів, S3-бакет і DynamoDB-таблицю для lock спочатку створюються через `module.s3_backend`, і лише після цього підключається remote state.

### 1. Початкова ініціалізація (локальний state)
Переконайтеся, що на першому кроці блок `backend "s3"` тимчасово закоментований (або ще не доданий):

```bash
terraform init
```

### 2. Створення S3-бакета та DynamoDB-таблиці (bootstrap)
Створіть лише модуль `s3_backend`, передавши назви бакета, таблиці блокування та теги:

```bash
terraform apply -target=module.s3_backend
```

Перевірте створені значення через outputs:

```bash
terraform output s3_bucket_name
terraform output dynamodb_table_name
```

### 3. Увімкнення remote state та міграція
Додайте/розкоментуйте `backend "s3"` у конфігурації провайдера (наприклад, у `providers.tf` або `backend.tf`), підставивши значення з попереднього кроку:

```hcl
terraform {
  backend "s3" {
    bucket         = "<s3_bucket_name>"
    key            = "django-eks/terraform.tfstate"
    region         = "eu-central-1"
    dynamodb_table = "<dynamodb_table_name>"
    encrypt        = true
  }
}
```

Виконайте міграцію локального `terraform.tfstate` у S3 (на запит підтвердіть копіювання `yes`):

```bash
terraform init -migrate-state
```

### 4. Повне розгортання та перевірка outputs
Після перенесення state застосуйте решту інфраструктури та звірити ключові виходи:

```bash
terraform validate
terraform apply
terraform output
```

> **Примітка щодо здачі/безпеки:** після успішної міграції локальний `terraform.tfstate` (якщо він не в `.gitignore`) не варто комітити в Git. Для HPA в `charts/django-app/values.yaml` залишається `autoscaling.enabled: false` (задокументовано в обмеженнях).


## Архітектура

```text
GitHub Repo (Django + Helm + Terraform)
   ├── Jenkins (CI: build & push) ──► AWS ECR (eu-central-1)
   └── Argo CD (CD: sync) ─────────► AWS EKS (django-app, monitoring, argocd, jenkins)
                                           │
                                           ▼
                                   AWS RDS (PostgreSQL)

Terraform state: S3 + DynamoDB (bootstrap через module.s3_backend)
```

## Змінні перед `terraform apply`
Обов'язково задай (через `terraform.tfvars` або `TF_VAR_*`):
- `db_password` — пароль майстер-користувача RDS
- `jenkins_admin_password` — пароль адміна Jenkins
- `grafana_admin_password` — пароль адміна Grafana
- `tfstate_bucket_name`, `tfstate_lock_table_name` — якщо передаєш у `module.s3_backend` / backend
- За потреби: `github_token`, `argocd_repo_url`, `jenkins_role_arn`

## Створення Kubernetes Secret
```bash
kubectl create secret generic django-app-secret \
  -n <namespace> \
  --from-literal=SECRET_KEY='<django-secret-key>' \
  --from-literal=DB_PASSWORD='<rds-password>'
```

## Доступ до Argo CD (port-forward)
Реліз називається `argo-cd`, тому ім'я сервісу може відрізнятися від `argocd-server` — спочатку перевір його:
```bash
kubectl get svc -n argocd
kubectl port-forward svc/argo-cd-argocd-server -n argocd 8080:443
```
