output "launch_template_id" {
  value       = aws_launch_template.app.id
  description = "ID do Launch Template criado"
}

output "autoscaling_group_id" {
  value       = aws_autoscaling_group.app.id
  description = "ID do Auto Scaling Group criado"
}

output "autoscaling_group_name" {
  value       = aws_autoscaling_group.app.name
  description = "Nome do Auto Scaling Group criado"
}
