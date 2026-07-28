# Módulo Compute (EC2 & Auto Scaling Group)

# Busca a AMI oficial mais recente do Amazon Linux 2023
data "aws_ami" "amazon_linux_2023" {
  most_recent = true
  owners      = ["amazon"]

  filter {
    name   = "name"
    values = ["al2023-ami-*-x86_64"]
  }

  filter {
    name   = "virtualization-type"
    values = ["hvm"]
  }
}

# Launch Template para o Auto Scaling Group
resource "aws_launch_template" "app" {
  name_prefix   = "${var.project_name}-${var.environment}-lt-"
  image_id      = data.aws_ami.amazon_linux_2023.id
  instance_type = var.instance_type

  iam_instance_profile {
    name = var.iam_instance_profile_name
  }

  vpc_security_group_ids = var.security_group_ids

  # Script de inicialização da instância (User Data)
  user_data = base64encode(<<-EOF
              #!/bin/bash
              dnf update -y
              dnf install -y httpd
              systemctl start httpd
              systemctl enable httpd
              echo "<h1>Infraestrutura Multi-Ambiente</h1><p>Ambiente: <strong>${var.environment}</strong></p><p>Projeto: <strong>${var.project_name}</strong></p>" > /var/www/html/index.html
              EOF
  )

  # Boas Práticas de Segurança: IMDSv2 obrigatório
  metadata_options {
    http_endpoint               = "enabled"
    http_tokens                 = "required" # Exige IMDSv2 para proteção contra SSRF
    http_put_response_hop_limit = 1
  }

  # Boas Práticas de Segurança: Criptografia em repouso nos volumes EBS
  block_device_mappings {
    device_name = "/dev/xvda"

    ebs {
      volume_size           = var.environment == "prod" ? 30 : 20
      volume_type           = "gp3"
      encrypted             = true # Criptografia de dados em repouso
      delete_on_termination = true
    }
  }

  # Monitoramento detalhado (útil para prod)
  monitoring {
    enabled = var.enable_monitoring
  }

  tag_specifications {
    resource_type = "instance"
    tags = {
      Name        = "${var.project_name}-${var.environment}-instance"
      Environment = var.environment
      Project     = var.project_name
    }
  }

  lifecycle {
    create_before_destroy = true
  }
}

# Auto Scaling Group
resource "aws_autoscaling_group" "app" {
  name_prefix         = "${var.project_name}-${var.environment}-asg-"
  vpc_zone_identifier = var.private_subnet_ids # Instâncias apenas em Subnets Privadas
  target_group_arns   = var.target_group_arns

  min_size         = var.min_size
  max_size         = var.max_size
  desired_capacity = var.desired_capacity

  health_check_type         = "ELB"
  health_check_grace_period = 300

  launch_template {
    id      = aws_launch_template.app.id
    version = "$Latest"
  }

  dynamic "tag" {
    for_each = {
      Name        = "${var.project_name}-${var.environment}-asg-node"
      Environment = var.environment
      Project     = var.project_name
    }
    content {
      key                 = tag.key
      value               = tag.value
      propagate_at_launch = true
    }
  }

  lifecycle {
    create_before_destroy = true
  }
}

# Política de Auto Scaling baseada em utilização de CPU
resource "aws_autoscaling_policy" "cpu_scaling" {
  name                   = "${var.project_name}-${var.environment}-cpu-policy"
  policy_type            = "TargetTrackingScaling"
  autoscaling_group_name = aws_autoscaling_group.app.name

  target_tracking_configuration {
    predefined_metric_specification {
      predefined_metric_type = "ASGAverageCPUUtilization"
    }

    target_value = var.cpu_target
  }
}
