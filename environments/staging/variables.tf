# ==============================================================================
# Configuração do Ambiente de Staging - Infraestrutura Multi-Ambiente
# Arquivo: variables.tf
# Descrição: Definição das variáveis do ambiente de staging
# ==============================================================================

variable "aws_region" {
  type        = string
  default     = "us-east-1"
  description = "Região AWS utilizada para a implantação dos recursos"
}

variable "environment" {
  type        = string
  default     = "staging"
  description = "Nome do ambiente de implantação"
}

variable "project_name" {
  type        = string
  default     = "infra-multi"
  description = "Nome do projeto utilizado na identificação e tags dos recursos"
}

variable "vpc_cidr" {
  type        = string
  default     = "10.1.0.0/16"
  description = "Bloco CIDR da VPC para o ambiente de staging"
}

variable "instance_type" {
  type        = string
  default     = "t3.small"
  description = "Tipo de instância EC2 para o Auto Scaling Group de staging"
}

variable "min_size" {
  type        = number
  default     = 2
  description = "Quantidade mínima de instâncias no Auto Scaling Group de staging"
}

variable "max_size" {
  type        = number
  default     = 4
  description = "Quantidade máxima de instâncias no Auto Scaling Group de staging"
}

variable "desired_capacity" {
  type        = number
  default     = 2
  description = "Capacidade desejada de instâncias no Auto Scaling Group de staging"
}

variable "allowed_ssh_cidr_blocks" {
  type        = list(string)
  default     = ["10.0.0.0/8"]
  description = "Lista de blocos CIDR permitidos para acesso SSH"
}

variable "db_password" {
  type        = string
  sensitive   = true
  description = "Senha do banco de dados armazenada no AWS Secrets Manager"
}
