output "ecr_repository_url" {
  description = "URL репозиторію ECR"
  value       = module.ecr.repository_url
}

output "rds_endpoint" {
  description = "Endpoint бази даних RDS"
  value       = module.rds.db_endpoint
}

output "eks_cluster_name" {
  description = "Назва кластера EKS"
  value       = module.eks.cluster_name
}

output "s3_bucket_name" {
  description = "Назва S3-бакета для Terraform state"
  value       = module.s3_backend.bucket_name
}

output "dynamodb_table_name" {
  description = "Назва DynamoDB-таблиці для блокування state"
  value       = module.s3_backend.dynamodb_table_name
}
