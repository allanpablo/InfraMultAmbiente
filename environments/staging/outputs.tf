# ==============================================================================
# Configuração do Ambiente de Staging - Infraestrutura Multi-Ambiente
# Arquivo: outputs.tf
# Descrição: Definição das saídas (outputs) do ambiente de staging
# ==============================================================================

output "vpc_id" {
  description = "ID da VPC criada para o ambiente de staging"
  value       = module.vpc.vpc_id
}

output "alb_dns_name" {
  description = "Nome DNS público do Application Load Balancer no ambiente de staging"
  value       = module.alb.alb_dns_name
}

output "staging_secret_arn" {
  description = "ARN do Secret contendo as credenciais de staging no AWS Secrets Manager"
  value       = aws_secretsmanager_secret.staging_credentials.arn
}
