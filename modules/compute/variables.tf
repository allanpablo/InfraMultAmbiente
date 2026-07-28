variable "instance_type" {
  type        = string
  description = "Tipo da instancia EC2 (ex: t3.micro para dev, t3.medium para prod)"
}

variable "environment" {
  type        = string
  description = "Nome do ambiente (dev, staging, prod)"
}

variable "project_name" {
  type        = string
  default     = "infra-multi"
  description = "Nome do projeto para identificacao dos recursos"
}

variable "iam_instance_profile_name" {
  type        = string
  description = "Nome do IAM Instance Profile associado a instancia EC2"
}

variable "security_group_ids" {
  type        = list(string)
  description = "Lista de IDs dos Security Groups aplicados a EC2"
}

variable "private_subnet_ids" {
  type        = list(string)
  description = "Lista de IDs das subnets privadas onde o ASG lancara as instancias"
}

variable "target_group_arns" {
  type        = list(string)
  description = "Lista de ARNs dos Target Groups do Load Balancer"
}

variable "min_size" {
  type        = number
  default     = 1
  description = "Quantidade minima de instancias no ASG"
}

variable "max_size" {
  type        = number
  default     = 3
  description = "Quantidade maxima de instancias no ASG"
}

variable "desired_capacity" {
  type        = number
  default     = 1
  description = "Capacidade desejada de instancias no ASG"
}

variable "cpu_target" {
  type        = number
  default     = 70.0
  description = "Porcentagem de CPU para disparar o auto scaling"
}

variable "enable_monitoring" {
  type        = bool
  default     = false
  description = "Habilita monitoramento detalhado CloudWatch de 1 em 1 minuto"
}
