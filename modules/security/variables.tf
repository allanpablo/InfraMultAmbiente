variable "vpc_id" {
  type        = string
  description = "ID da VPC onde os Security Groups serao criados"
}

variable "environment" {
  type        = string
  description = "Nome do ambiente (dev, staging, prod)"
}

variable "project_name" {
  type        = string
  default     = "infra-multi"
  description = "Nome do projeto para padronizacao de recursos"
}

variable "allowed_ssh_cidr_blocks" {
  type        = list(string)
  default     = ["0.0.0.0/0"]
  description = "Lista de blocos CIDR autorizados a conectar via SSH na EC2"
}
