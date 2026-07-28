# ==============================================================================
# Variáveis de Entrada - Ambiente de Produção (prod)
# Arquivo: variables.tf
# Descrição: Definição de variáveis configuráveis com valores padrão para produção
# ==============================================================================

variable "aws_region" {
  description = "Região da AWS onde os recursos serão provisionados"
  type        = string
  default     = "us-east-1"
}

variable "environment" {
  description = "Nome do ambiente de implantação"
  type        = string
  default     = "prod"
}

variable "project_name" {
  description = "Nome do projeto utilizado para identificação e tagging dos recursos"
  type        = string
  default     = "infra-multi"
}

variable "vpc_cidr" {
  description = "Bloco CIDR principal da VPC de produção"
  type        = string
  default     = "10.2.0.0/16"
}

variable "instance_type" {
  description = "Tipo de instância EC2 para o ambiente de produção"
  type        = string
  default     = "t3.medium"
}

variable "min_size" {
  description = "Quantidade mínima de instâncias no Auto Scaling Group"
  type        = number
  default     = 2
}

variable "max_size" {
  description = "Quantidade máxima de instâncias no Auto Scaling Group"
  type        = number
  default     = 6
}

variable "desired_capacity" {
  description = "Capacidade desejada de instâncias no Auto Scaling Group"
  type        = number
  default     = 3
}

variable "allowed_ssh_cidr_blocks" {
  description = "Lista de blocos CIDR permitidos para acesso SSH"
  type        = list(string)
  default     = ["192.168.1.0/24"]
}

variable "db_password" {
  description = "Senha do banco de dados/credenciais armazenada no Secrets Manager"
  type        = string
  sensitive   = true
}
