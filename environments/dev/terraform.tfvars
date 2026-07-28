# Valorações específicas para o ambiente de Desenvolvimento (DEV)
vpc_cidr                = "10.0.0.0/16"
instance_type          = "t3.micro"
min_size               = 1
max_size               = 2
desired_capacity       = 1
allowed_ssh_cidr_blocks = ["0.0.0.0/0"]
