output "alb_security_group_id" {
  value       = aws_security_group.alb.id
  description = "ID do Security Group do Application Load Balancer"
}

output "ec2_security_group_id" {
  value       = aws_security_group.ec2.id
  description = "ID do Security Group das instancias EC2"
}

output "iam_instance_profile_name" {
  value       = aws_iam_instance_profile.ec2_profile.name
  description = "Nome do IAM Instance Profile anexado as instancias EC2"
}

output "iam_role_arn" {
  value       = aws_iam_role.ec2_role.arn
  description = "ARN da IAM Role das instancias EC2"
}
