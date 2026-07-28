# ==============================================================================
# Configuração do Ambiente de Staging - Infraestrutura Multi-Ambiente
# Arquivo: terraform.tfvars
# Descrição: Valores específicos de variáveis para o ambiente de staging
# ==============================================================================

vpc_cidr                = "10.1.0.0/16"
instance_type           = "t3.small"
min_size                = 2
max_size                = 4
desired_capacity        = 2
allowed_ssh_cidr_blocks = ["10.0.0.0/8"]
db_password             = "StagingSuperSecretPass2026!"
