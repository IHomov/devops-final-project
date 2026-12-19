variable "bucket_name" {
  type        = string
  description = "Унікальне ім'я S3-бакета для Terraform state"
}

variable "lock_table_name" {
  type        = string
  description = "Ім'я DynamoDB-таблиці для state locking"
}

variable "tags" {
  type        = map(string)
  default     = {}
  description = "Теги ресурсів"
}
