# Infraestrutura com Terraform

Provisiona a rede, a maquina da aplicacao e o banco no LocalStack.

Modulos:

- `modules/network` VPC, sub-redes, gateway, rota e grupos de seguranca
- `modules/compute` chave SSH e instancia da aplicacao
- `modules/database` grupo de sub-redes e instancia MySQL

O estado fica em `/mnt/c/devops/tfstate/facil-solidario/`, fora do repositorio.

Para rodar, dentro do WSL:

    docker compose -f docker-compose.localstack.yml up -d
    mkdir -p chaves && ssh-keygen -t rsa -b 4096 -f chaves/id_rsa -N ""
    cp terraform.tfvars.example terraform.tfvars
    terraform init
    terraform plan
    terraform apply

Os outputs `ip_aplicacao`, `endereco_banco` e `porta_banco` sao usados
no inventario do Ansible.
