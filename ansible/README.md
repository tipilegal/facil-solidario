# Ansible

Instala o Docker e sobe a aplicacao na maquina que o Terraform criou.

O inventario e gerado a partir dos outputs do Terraform e nao vai para o
repositorio. Segredos ficam em `group_vars/all/vault.yml`, cifrado com
ansible-vault; `vault.yml.example` lista as variaveis.

O LocalStack nao entrega uma maquina com SSH, entao o container em
`alvo/` faz esse papel. Rode o Terraform antes dele.

    ansible-galaxy collection install -r requirements.yml
    cd alvo && docker compose up -d --build && cd ..
    ./inventario/gerar.sh
    ansible-playbook playbook.yml --ask-vault-pass
