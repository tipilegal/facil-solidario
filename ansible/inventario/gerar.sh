#!/bin/bash
set -e

RAIZ="$(cd "$(dirname "$0")/../.." && pwd)"
TERRAFORM_DIR="$RAIZ/terraform"
SAIDA="$(cd "$(dirname "$0")" && pwd)/hosts.yml"

HOST_SSH="${HOST_SSH:-localhost}"
PORTA_SSH="${PORTA_SSH:-2222}"

# o /mnt/c monta como 0777 e o ssh recusa a chave
CHAVE_ORIGEM="$(cd "$(dirname "$0")/../../terraform/chaves" && pwd)/id_rsa"
CHAVE="$HOME/.ssh/facil-solidario/id_rsa"
mkdir -p "$(dirname "$CHAVE")"
cp "$CHAVE_ORIGEM" "$CHAVE"
chmod 600 "$CHAVE"

cd "$TERRAFORM_DIR"
IP_APP=$(terraform output -raw ip_aplicacao)
ENDERECO_BANCO=$(terraform output -raw endereco_banco)
PORTA_BANCO=$(terraform output -raw porta_banco)
PORTA_BANCO_INTERNA=$(terraform output -raw porta_banco_interna)
NOME_BANCO=$(terraform output -raw nome_banco)
USUARIO_BANCO=$(terraform output -raw usuario_banco)
PORTA_APP=$(terraform output -raw porta_aplicacao)

cd "$RAIZ"
cat > "$SAIDA" <<INVENTARIO
# gerado por gerar.sh
aplicacao:
  hosts:
    app-homologacao:
      ansible_host: $HOST_SSH
      ansible_port: $PORTA_SSH
      ansible_user: ubuntu
      ansible_ssh_private_key_file: $CHAVE
      ansible_ssh_common_args: -o StrictHostKeyChecking=no -o UserKnownHostsFile=/dev/null
  vars:
    ip_instancia: $IP_APP
    endereco_banco: $ENDERECO_BANCO
    porta_banco: $PORTA_BANCO_INTERNA
    porta_banco_publicada: $PORTA_BANCO
    nome_banco: $NOME_BANCO
    usuario_banco: $USUARIO_BANCO
    porta_aplicacao: $PORTA_APP
INVENTARIO

echo "Inventario gerado em $SAIDA"
echo "  instancia no Terraform: $IP_APP"
echo "  acesso SSH:             $HOST_SSH:$PORTA_SSH"
echo "  banco:                  $ENDERECO_BANCO:$PORTA_BANCO_INTERNA (host: $PORTA_BANCO)"
