# 🚀 Automatizando Infraestrutura na AWS com Terraform e Docker

## 📋 Sobre o Projeto

Este projeto demonstra a aplicação prática de **Infrastructure as Code (IaC)** para automatizar o provisionamento de recursos na nuvem AWS. A proposta é criar um ambiente containerizado com Docker que possui todas as ferramentas necessárias para gerenciar infraestrutura de forma programática.

---

## 🎯 O Desafio

Em ambientes corporativos modernos, provisionar infraestrutura manualmente é ineficiente, propenso a erros e difícil de replicar. Este projeto resolve esse problema ao:

- **Eliminar configurações manuais** → Toda infraestrutura é definida como código
- **Garantir consistência** → O mesmo código gera o mesmo resultado, sempre
- **Facilitar a colaboração** → Código versionado permite trabalho em equipe
- **Acelerar deploys** → Infraestrutura pronta em minutos, não horas

---

## 🛠️ O Que Foi Construído

### 1. Container Docker com Ambiente de IaC

Criei uma imagem Docker personalizada que funciona como um **ambiente de desenvolvimento portátil** para infraestrutura. Essa imagem inclui:

| Ferramenta | Versão | Propósito |
|------------|--------|-----------|
| **Ubuntu** | Latest | Sistema operacional base |
| **Terraform** | 1.6.2 | Provisionamento de infraestrutura como código |
| **AWS CLI** | v2 | Interação com serviços da AWS via linha de comando |

**Por que Docker?** → Garante que qualquer pessoa da equipe tenha o mesmo ambiente, independente do sistema operacional local.

### 2. Código Terraform para Provisionamento EC2

O arquivo `main.tf` define a infraestrutura desejada de forma declarativa:

```hcl
provider "aws" {
  region = "us-east-1"
}

resource "aws_instance" "tarefa1" {
  ami           = "ami-00e428798e77d38d9"
  instance_type = "t2.micro"
  
  tags = {
    Name = "lab1-terraform"
  }
}
```

**O que esse código faz:**
- Configura o provider AWS na região `us-east-1` (Norte da Virgínia)
- Provisiona uma instância EC2 do tipo `t2.micro` (elegível ao Free Tier)
- Aplica tags para identificação e organização dos recursos

---

## 🔄 Fluxo de Trabalho

```
┌─────────────────┐     ┌─────────────────┐     ┌─────────────────┐
│   Dockerfile    │────▶│  Docker Image   │────▶│   Container     │
│  (Definição)    │     │  (Terraform +   │     │  (Ambiente      │
│                 │     │   AWS CLI)      │     │   Pronto)       │
└─────────────────┘     └─────────────────┘     └────────┬────────┘
                                                         │
                                                         ▼
┌─────────────────┐     ┌─────────────────┐     ┌─────────────────┐
│   Instância     │◀────│    Terraform    │◀────│    main.tf      │
│   EC2 na AWS    │     │  (apply/plan)   │     │  (Código IaC)   │
└─────────────────┘     └─────────────────┘     └─────────────────┘
```

---

## 💡 Competências Demonstradas

- **Infrastructure as Code (IaC)** → Uso de Terraform para definir infraestrutura de forma declarativa
- **Containerização** → Criação de imagens Docker customizadas com Dockerfile
- **Cloud Computing (AWS)** → Provisionamento de recursos na Amazon Web Services
- **DevOps Practices** → Automação e padronização de ambientes de desenvolvimento
- **Documentação Técnica** → Código comentado e instruções claras

---

## 🚀 Como Executar

### Pré-requisitos
- Docker instalado
- Conta AWS configurada com credenciais de acesso

### Passo a Passo

```bash
# 1. Construir a imagem Docker
docker build -t dsa-terraform-image:lab1 .

# 2. Iniciar o container
docker run -dit --name dsa-lab1 dsa-terraform-image:lab1 /bin/bash

# 3. Acessar o container
docker exec -it dsa-lab1 /bin/bash

# 4. Navegar até o diretório do projeto
cd /lab1

# 5. Inicializar o Terraform
terraform init

# 6. Visualizar o plano de execução
terraform plan

# 7. Aplicar a infraestrutura
terraform apply
```

---

## 📁 Estrutura do Projeto

```
📦 Lab_1_projeto_automatizando_a_infraestrutura
├── 📄 Dockerfile    # Definição do ambiente containerizado
├── 📄 main.tf       # Código Terraform para provisionamento EC2
├── 📄 LEIAME.txt    # Instruções de execução
└── 📄 README.md     # Documentação do projeto
```

---

## 🏷️ Tecnologias Utilizadas

![Terraform](https://img.shields.io/badge/Terraform-7B42BC?style=for-the-badge&logo=terraform&logoColor=white)
![Docker](https://img.shields.io/badge/Docker-2496ED?style=for-the-badge&logo=docker&logoColor=white)
![AWS](https://img.shields.io/badge/AWS-232F3E?style=for-the-badge&logo=amazon-aws&logoColor=white)
![Ubuntu](https://img.shields.io/badge/Ubuntu-E95420?style=for-the-badge&logo=ubuntu&logoColor=white)

