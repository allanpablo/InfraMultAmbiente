# Infraestrutura Multi-Ambiente com Terraform (AWS)

Este projeto implementa uma infraestrutura distribuída em três ambientes distintos (**dev**, **staging** e **prod**) utilizando **Terraform** e **AWS**. A arquitetura foi desenhada seguindo as melhores práticas de Infraestrutura como Código (IaC), modularidade, segurança e reutilização de código.

---

## 🏛️ Arquitetura do Projeto

A infraestrutura é composta pelos seguintes componentes principais:

- **VPC (Virtual Private Cloud)**: Rede isolada com subnets públicas e privadas em múltiplas zonas de disponibilidade (Multi-AZ), Internet Gateway e NAT Gateway.
- **ALB (Application Load Balancer)**: Balanceador de carga posicionado nas subnets públicas para distribuição de tráfego HTTP/HTTPS.
- **Auto Scaling Group (EC2)**: Instâncias computacionais em subnets privadas gerenciadas por Launch Templates e políticas de escalabilidade automática baseadas em CPU.
- **Security Groups & IAM**: Regras de firewall estritas (princípio do menor privilégio), perfil de instância IAM para AWS Systems Manager (SSM) sem exposição direta de SSH e acesso seguro ao Secrets Manager.
- **AWS Secrets Manager**: Gerenciamento e criptografia de credenciais sensíveis e variáveis de ambiente fora do controle de versão.

---

## 📁 Estrutura de Diretórios

```
InfraMultiAmbiente/
├── environments/            # Configurações específicas de cada ambiente
│   ├── dev/                 # Ambiente de Desenvolvimento
│   │   ├── main.tf
│   │   ├── variables.tf
│   │   ├── outputs.tf
│   │   └── terraform.tfvars
│   ├── staging/             # Ambiente de Homologação/Staging
│   │   ├── main.tf
│   │   ├── variables.tf
│   │   ├── outputs.tf
│   │   └── terraform.tfvars
│   └── prod/                # Ambiente de Produção
│       ├── main.tf
│       ├── variables.tf
│       ├── outputs.tf
│       └── terraform.tfvars
├── modules/                 # Módulos reutilizáveis do Terraform
│   ├── vpc/                 # Módulo de Rede (VPC, Subnets, IGW, NAT GW)
│   │   ├── main.tf
│   │   ├── variables.tf
│   │   └── outputs.tf
│   ├── security/            # Módulo de Segurança (Security Groups, IAM Roles/Policies)
│   │   ├── main.tf
│   │   ├── variables.tf
│   │   └── outputs.tf
│   ├── compute/             # Módulo Computacional (Launch Template, ASG, Scaling Policies)
│   │   ├── main.tf
│   │   ├── variables.tf
│   │   └── outputs.tf
│   └── alb/                 # Módulo de Balanceamento de Carga (ALB, Target Group, Listeners)
│       ├── main.tf
│       ├── variables.tf
│       └── outputs.tf
├── .gitignore               # Proteção contra versionamento de estados e arquivos sensíveis
└── README.md                # Documentação completa do projeto
```

---

## ⚙️ Comparativo entre Ambientes

| Recurso / Configuração | Desenvolvimento (`dev`) | Homologação (`staging`) | Produção (`prod`) |
| :--- | :--- | :--- | :--- |
| **VPC CIDR** | `10.0.0.0/16` | `10.1.0.0/16` | `10.2.0.0/16` |
| **Tipo de Instância EC2** | `t3.micro` | `t3.small` | `t3.medium` |
| **Capacidade ASG (Min/Desejada/Max)** | 1 / 1 / 2 | 2 / 2 / 4 | 2 / 3 / 6 |
| **Target CPU Scaling** | 80% | 70% | 60% |
| **Proteção de Exclusão do ALB** | Desabilitado | Desabilitado | **Habilitado** |
| **Access Logs no ALB** | Desabilitado | Habilitado | **Habilitado** |
| **Monitoramento Detalhado EC2** | Desabilitado | Desabilitado | **Habilitado (CloudWatch 1-min)** |
| **Criptografia EBS** | Habilitada (Padrão) | Habilitada (Padrão) | **Habilitada (Padrão)** |
| **Acesso SSH (Porta 22)** | Qual quer origem (Dev) | Restrito à VPN interna | **Restrito a IP Corporativo** |

---

## 🔐 Melhores Práticas de Segurança Implementadas

1. **Isolamento de Recursos**: Instâncias EC2 rodam exclusivamente em subnets privadas sem IPs públicos diretos.
2. **Menor Privilégio no Firewall**: O Security Group das instâncias aceita tráfego HTTP (porta 80) **apenas** vindo do Security Group do ALB.
3. **IMDSv2 Obrigatório**: Enforcement de tokens no serviço de metadados das instâncias EC2 para mitigação de ataques SSRF.
4. **Gerenciamento de Segredos**: Credenciais e senhas são provisionadas diretamente no **AWS Secrets Manager** com criptografia em repouso (KMS/AWS managed key).
5. **Acesso Sem Chaves SSH (SSM)**: Perfis IAM contam com a política `AmazonSSMManagedInstanceCore`, permitindo acesso Shell via AWS Systems Manager Session Manager sem expor portas de SSH.
6. **Criptografia de Dados**: Volumes EBS do Auto Scaling Group possuem criptografia ativada por padrão (`encrypted = true`).

---

## 🚀 Instruções de Implantação

### Pré-requisitos
- [Terraform CLI](https://developer.hashicorp.com/terraform/downloads) (versão >= 1.0.0)
- [AWS CLI](https://aws.amazon.com/cli/) configurado com credenciais válidas (`aws configure`)

### Passo a Passo

1. **Clonar o Repositório**:
   ```bash
   git clone https://github.com/seu-usuario/InfraMultiAmbiente.git
   cd InfraMultiAmbiente
   ```

2. **Escolher o Ambiente Desejado** (Exemplo com `dev`):
   ```bash
   cd environments/dev
   ```

3. **Inicializar o Terraform**:
   ```bash
   terraform init
   ```

4. **Validar a Configuração**:
   ```bash
   terraform validate
   ```

5. **Visualizar o Plano de Execução**:
   ```bash
   terraform plan -var="db_password=SuaSenhaSeguraAqui123!"
   ```

6. **Aplicar a Infraestrutura**:
   ```bash
   terraform apply -var="db_password=SuaSenhaSeguraAqui123!"
   ```

7. **Destruir os Recursos** (quando necessário):
   ```bash
   terraform destroy -var="db_password=SuaSenhaSeguraAqui123!"
   ```

---

## 📌 Variáveis Sensíveis

Variáveis marcadas como `sensitive = true` (como `db_password`) **não são exibidas em texto plano** nos logs do Terraform. Para ambientes de produção, recomenda-se passar variáveis através de variáveis de ambiente do sistema operacional:

```bash
export TF_VAR_db_password="SuaSenhaProdAltamenteSegura!"
terraform apply
```

---

## 📝 Licença

Este projeto foi desenvolvido como parte do desafio prático de Infraestrutura como Código (IaC) com Terraform.
