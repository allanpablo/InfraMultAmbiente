# Ambient DEV - Main Configuration

provider "aws" {
  region = var.aws_region
}

# Módulo VPC (Rede de Desenvolvimeto)
module "vpc" {
  source = "../../modules/vpc"

  vpc_cidr     = var.vpc_cidr
  environment  = var.environment
  project_name = var.project_name
}

# Módulo de Segurança (Security Groups & IAM)
module "security" {
  source = "../../modules/security"

  vpc_id                  = module.vpc.vpc_id
  environment             = var.environment
  project_name            = var.project_name
  allowed_ssh_cidr_blocks = var.allowed_ssh_cidr_blocks
}

# Módulo Load Balancer (ALB)
module "alb" {
  source = "../../modules/alb"

  vpc_id                      = module.vpc.vpc_id
  public_subnet_ids           = module.vpc.public_subnet_ids
  security_group_ids          = [module.security.alb_security_group_id]
  environment                 = var.environment
  project_name                = var.project_name
  enable_deletion_protection = false
  enable_access_logs          = false
}

# Módulo Computacional (EC2 & Auto Scaling)
module "compute" {
  source = "../../modules/compute"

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
  cpu_target                = 80.0
  enable_monitoring         = false
}

# AWS Secrets Manager - Armazenamento Seguro de Credenciais e Variáveis de Ambiente
resource "aws_secretsmanager_secret" "app_secret" {
  name        = "${var.project_name}-${var.environment}-app-credentials"
  description = "Credenciais sensiveis do aplicativo para o ambiente de dev"

  tags = {
    Environment = var.environment
    Project     = var.project_name
  }
}

# Versão do Segredo no Secrets Manager (Criptografado com chave padrao AWS KMS)
resource "aws_secretsmanager_secret_version" "app_secret_val" {
  secret_id = aws_secretsmanager_secret.app_secret.id
  secret_string = jsonencode({
    DB_HOST     = "dev-db.internal"
    DB_USER     = "dev_user"
    DB_PASSWORD = var.db_password
    API_KEY     = "dev-api-key-12345"
    APP_ENV     = "development"
  })
}
