output "vpc_id" {
  value       = module.vpc.vpc_id
  description = "ID da VPC de Desenvolvimento"
}

output "alb_dns_name" {
  value       = module.alb.alb_dns_name
  description = "DNS publico para acessar a aplicacao em DEV"
}

output "dev_secret_arn" {
  value       = aws_secretsmanager_secret.app_secret.arn
  description = "ARN do Segredo criado no AWS Secrets Manager para DEV"
}
