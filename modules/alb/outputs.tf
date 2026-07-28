output "alb_id" {
  value       = aws_lb.main.id
  description = "ID do Application Load Balancer"
}

output "alb_arn" {
  value       = aws_lb.main.arn
  description = "ARN do Application Load Balancer"
}

output "alb_dns_name" {
  value       = aws_lb.main.dns_name
  description = "Nome de DNS publico gerado para acessar o ALB"
}

output "target_group_arn" {
  value       = aws_lb_target_group.main.arn
  description = "ARN do Target Group criado"
}

output "target_group_arns" {
  value       = [aws_lb_target_group.main.arn]
  description = "Lista contendo o ARN do Target Group (util para integracao com ASG)"
}
