variable "project_name" {
  type = string
}

variable "vpc_id" {
  type = string
}

variable "subnet_ids" {
  type = list(string)
}

variable "allowed_cidr_blocks" {
  type        = list(string)
  description = "CIDR-блоки (наприклад, VPC CIDR), яким дозволено доступ до БД"
}

variable "db_name" {
  type    = string
  default = "django_db"
}

variable "db_username" {
  type    = string
  default = "django_user"
}

variable "db_password" {
  type      = string
  sensitive = true
}

variable "instance_class" {
  type    = string
  default = "db.t3.micro"
}

variable "allocated_storage" {
  type    = number
  default = 20
}

variable "engine_version" {
  type    = string
  default = "16.16"
}

variable "tags" {
  type    = map(string)
  default = {}
}
