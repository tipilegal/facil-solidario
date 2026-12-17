# Terraform

Sobe a rede, a maquina da aplicacao e o banco no LocalStack.

Estado em `/mnt/c/devops/tfstate/facil-solidario/`, fora do repositorio.

A senha em `terraform.tfvars` tem que ser a mesma de `vault_senha_banco`
no vault do Ansible.

    docker compose -f docker-compose.localstack.yml up -d
    mkdir -p chaves && ssh-keygen -t rsa -b 4096 -f chaves/id_rsa -N ""
    cp terraform.tfvars.example terraform.tfvars
    terraform init
    terraform apply

O RDS e pago no LocalStack, entao o modulo database sobe o MySQL em
container.
