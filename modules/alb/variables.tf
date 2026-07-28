variable "environment" {
  type        = string
  description = "Nome do ambiente (dev, staging, prod)"
}

variable "project_name" {
  type        = string
  default     = "infra-multi"
  description = "Nome do projeto para padronizacao"
}

variable "vpc_id" {
  type        = string
  description = "ID da VPC onde o Target Group sera associado"
}

variable "public_subnet_ids" {
  type        = list(string)
  description = "Lista de IDs das Subnets Publicas onde o ALB sera implantado"
}

variable "security_group_ids" {
  type        = list(string)
  description = "Lista de Security Groups associados ao ALB"
}

variable "enable_deletion_protection" {
  type        = bool
  default     = false
  description = "Habilita a protecao contra exclusao acidental no ALB (Recomendado true para prod)"
}

variable "enable_access_logs" {
  type        = bool
  default     = false
  description = "Habilita o envio de logs de acesso do ALB para um Bucket S3"
}
