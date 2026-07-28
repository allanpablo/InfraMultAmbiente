# ==============================================================================
# Valores de Saída (Outputs) - Ambiente de Produção (prod)
# Arquivo: outputs.tf
# Descrição: Exposição de informações relevantes da infraestrutura de produção
# ==============================================================================

output "vpc_id" {
  description = "ID da VPC de produção criada"
  value       = module.vpc.vpc_id
}

output "alb_dns_name" {
  description = "Nome DNS público do Application Load Balancer de produção"
  value       = module.alb.alb_dns_name
}

output "prod_secret_arn" {
  description = "ARN do segredo de produção criado no AWS Secrets Manager"
  value       = aws_secretsmanager_secret.prod_credentials.arn
}
