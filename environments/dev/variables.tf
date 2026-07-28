variable "aws_region" {
  type        = string
  default     = "us-east-1"
  description = "Regiao AWS para implantacao da infraestrutura"
}

variable "environment" {
  type        = string
  default     = "dev"
  description = "Nome do ambiente"
}

variable "project_name" {
  type        = string
  default     = "infra-multi"
  description = "Nome do projeto"
}

variable "vpc_cidr" {
  type        = string
  default     = "10.0.0.0/16"
  description = "Bloco CIDR da VPC de desenvolvimento"
}

variable "instance_type" {
  type        = string
  default     = "t3.micro"
  description = "Tamanho da instancia EC2 em dev (economico)"
}

variable "min_size" {
  type        = number
  default     = 1
  description = "Quantidade minima de instancias no ASG"
}

variable "max_size" {
  type        = number
  default     = 2
  description = "Quantidade maxima de instancias no ASG"
}

variable "desired_capacity" {
  type        = number
  default     = 1
  description = "Capacidade desejada no ASG"
}

variable "allowed_ssh_cidr_blocks" {
  type        = list(string)
  default     = ["0.0.0.0/0"]
  description = "Blocos de IP autorizados para acesso SSH em dev"
}

variable "db_password" {
  type        = string
  sensitive   = true
  description = "Senha do banco de dados (gerenciada fora do codigo)"
}
