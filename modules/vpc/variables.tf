variable "vpc_cidr" {
  type        = string
  description = "Bloco CIDR para a VPC (ex: 10.0.0.0/16)"
}

variable "environment" {
  type        = string
  description = "Nome do ambiente de implantacao (ex: dev, staging, prod)"
}

variable "project_name" {
  type        = string
  default     = "infra-multi"
  description = "Nome do projeto utilizado na identificacao e tag dos recursos"
}

variable "public_subnet_count" {
  type        = number
  default     = 2
  description = "Numero de subnets publicas a serem criadas"
}

variable "private_subnet_count" {
  type        = number
  default     = 2
  description = "Numero de subnets privadas a serem criadas"
}
