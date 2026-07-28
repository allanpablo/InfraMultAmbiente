# ==============================================================================
# Configuração do Ambiente de Staging - Infraestrutura Multi-Ambiente
# Arquivo: main.tf
# Descrição: Definição dos módulos de infraestrutura e recursos de staging
# ==============================================================================

terraform {
  required_version = ">= 1.0"
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
}

# Configuração do Provedor AWS
provider "aws" {
  region = var.aws_region
}

# Módulo VPC para a rede de staging
module "vpc" {
  source       = "../../modules/vpc"
  vpc_cidr     = var.vpc_cidr
  environment  = var.environment
  project_name = var.project_name
}

# Módulo de Segurança (Security Groups e IAM Role/Instance Profile)
module "security" {
  source                  = "../../modules/security"
  vpc_id                  = module.vpc.vpc_id
  environment             = var.environment
  project_name            = var.project_name
  allowed_ssh_cidr_blocks = var.allowed_ssh_cidr_blocks
}

# Módulo Application Load Balancer (ALB)
module "alb" {
  source                     = "../../modules/alb"
  vpc_id                     = module.vpc.vpc_id
  public_subnet_ids          = module.vpc.public_subnet_ids
  security_group_ids         = [module.security.alb_security_group_id]
  environment                = var.environment
  project_name               = var.project_name
  enable_deletion_protection = false
  enable_access_logs         = true
}

# Módulo de Computação (Auto Scaling Group e Launch Template)
module "compute" {
  source                    = "../../modules/compute"
  instance_type             = var.instance_type
  environment               = var.environment
  project_name              = var.project_name
  iam_instance_profile_name = module.security.iam_instance_profile_name
  security_group_ids        = [module.security.ec2_security_group_id]
  private_subnet_ids        = module.vpc.private_subnet_ids
  target_group_arns         = module.alb.target_group_arns
  min_size                  = var.min_size
  max_size                  = var.max_size
  desired_capacity          = var.desired_capacity
  cpu_target                = 70.0
  enable_monitoring         = false
}

# Secret do AWS Secrets Manager para credenciais de staging
resource "aws_secretsmanager_secret" "staging_credentials" {
  name                    = "${var.project_name}-${var.environment}-credentials"
  description             = "Credenciais do banco de dados e aplicações para o ambiente de staging"
  recovery_window_in_days = 0

  tags = {
    Environment = var.environment
    Project     = var.project_name
  }
}

# Versão do Secret contendo o payload JSON de exemplo
resource "aws_secretsmanager_secret_version" "staging_credentials_version" {
  secret_id = aws_secretsmanager_secret.staging_credentials.id
  secret_string = jsonencode({
    username = "staging_user"
    password = var.db_password
    engine   = "postgres"
    port     = 5432
  })
}
