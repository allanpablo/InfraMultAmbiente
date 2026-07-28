# ==============================================================================
# Configuração de Infraestrutura - Ambiente de Produção (prod)
# Arquivo: main.tf
# Descrição: Provedor AWS, invocação dos módulos (VPC, Security, ALB, Compute)
#            e gerenciamento de segredos no AWS Secrets Manager.
# ==============================================================================

terraform {
  required_version = ">= 1.0.0"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
}

provider "aws" {
  region = var.aws_region
}

# ------------------------------------------------------------------------------
# Módulo de Rede (VPC)
# ------------------------------------------------------------------------------
module "vpc" {
  source       = "../../modules/vpc"
  vpc_cidr     = var.vpc_cidr
  environment  = var.environment
  project_name = var.project_name
}

# ------------------------------------------------------------------------------
# Módulo de Segurança (Security Groups e IAM Profiles)
# ------------------------------------------------------------------------------
module "security" {
  source                  = "../../modules/security"
  vpc_id                  = module.vpc.vpc_id
  environment             = var.environment
  project_name            = var.project_name
  allowed_ssh_cidr_blocks = var.allowed_ssh_cidr_blocks
}

# ------------------------------------------------------------------------------
# Módulo de Balanceamento de Carga (Application Load Balancer)
# ------------------------------------------------------------------------------
module "alb" {
  source                     = "../../modules/alb"
  vpc_id                     = module.vpc.vpc_id
  public_subnet_ids          = module.vpc.public_subnet_ids
  security_group_ids         = [module.security.alb_security_group_id]
  environment                = var.environment
  project_name               = var.project_name
  enable_deletion_protection = true
  enable_access_logs         = true
}

# ------------------------------------------------------------------------------
# Módulo Computacional (Auto Scaling Group e Launch Template)
# ------------------------------------------------------------------------------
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
  cpu_target                = 60.0
  enable_monitoring         = true
}

# ------------------------------------------------------------------------------
# AWS Secrets Manager - Credenciais de Produção
# ------------------------------------------------------------------------------
resource "aws_secretsmanager_secret" "prod_credentials" {
  name        = "${var.project_name}-${var.environment}-credentials"
  description = "Credenciais de produção armazenadas de forma segura no AWS Secrets Manager"

  tags = {
    Environment = var.environment
    Project     = var.project_name
  }
}

resource "aws_secretsmanager_secret_version" "prod_credentials_version" {
  secret_id = aws_secretsmanager_secret.prod_credentials.id
  secret_string = jsonencode({
    username = "admin"
    password = var.db_password
  })
}
