# ==============================================================================
# Valores das Variáveis do Ambiente de Produção (prod)
# Arquivo: terraform.tfvars
# Descrição: Definição explícita dos valores das variáveis para produção
# ==============================================================================

vpc_cidr                = "10.2.0.0/16"
instance_type           = "t3.medium"
min_size                = 2
max_size                = 6
desired_capacity        = 3
allowed_ssh_cidr_blocks = ["192.168.1.0/24"]
