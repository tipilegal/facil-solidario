# Fácil Solidário

Esse repositório é um fork do [Fácil Solidário](https://github.com/victorfreire7/facil-solidario), um TCC feito na ETEC Professor Adhemar Batista Heméritas. A aplicação (Node, Express, Sequelize e MySQL) é dos autores originais. Eu peguei o projeto pra montar a parte de DevOps em volta dele, sem mexer na regra de negócio.

## O que eu fiz

### Histórico do Git

Comecei auditando o histórico. Não tinha credencial vazada (rodei o Gitleaks em todos os commits e não achou nada), mas tinha uns 5 MB de arquivo que nunca deveria ter sido versionado, e o `package-lock.json` estava no `.gitignore`, o que impedia o `npm ci` de rodar. Limpei com `git filter-repo` e reorganizei tudo em Gitflow, com features, releases e hotfixes. As versões estão nas tags, da `v1.0.0` até a `v1.3.0`. A `main` e a `develop` só aceitam mudança por PR e com o CI passando.

### Docker

O `Dockerfile` é multi-stage, roda com o usuário `node` e tem healthcheck. O `docker-compose.yml` sobe o MySQL, um container que cria as tabelas e a aplicação.

Colocar a aplicação em container mostrou três bugs que já existiam:

1. O SendGrid, o node-cron e o random-string-generator estavam em `devDependencies`. Instalando só as dependências de produção, a aplicação quebrava logo na primeira linha.
2. A aplicação consulta a tabela de admins antes do `db.sync()` terminar. Resolvi com o `scripts/init-db.js`, que roda antes num container separado.
3. O `sgMail.send()` não tinha `.catch()`, então uma chave inválida do SendGrid derrubava o Node inteiro. Esse foi o único ajuste que fiz no código da aplicação.

### Testes e pipeline

São 11 testes com Jest nos middlewares de autenticação e CSRF.

O CI no GitHub Actions roda os testes, o Gitleaks, o Semgrep e o build da imagem com o Trivy. Se algum falhar, o merge fica bloqueado. O CD publica a imagem no Docker Hub, sobe em homologação, roda o OWASP ZAP contra ela e só vai pra produção depois de aprovação manual.

### Kubernetes

Os manifestos ficam em `k8s/` e eu testei num cluster kind com três nós. A aplicação roda com duas réplicas e probes de liveness, readiness e startup. O MySQL é um StatefulSet. Também tem Service, Ingress, ConfigMap, Secret, HPA (de 2 a 8 réplicas por CPU), ResourceQuota e LimitRange.

### Terraform e Ansible

O Terraform usa o LocalStack e está dividido em três módulos: network, compute e database. O estado fica fora do repositório. Como o RDS é pago no LocalStack, o módulo database sobe o MySQL em container.

O Ansible instala o Docker e sobe a aplicação na máquina criada pelo Terraform. O inventário é gerado a partir dos outputs do Terraform e os segredos ficam no Ansible Vault. O LocalStack não entrega uma máquina de verdade com SSH, então o `ansible/alvo` tem um container Ubuntu que faz esse papel.

Tem mais detalhe em [terraform/README.md](terraform/README.md) e [ansible/README.md](ansible/README.md).

## Rodando

Com Docker:

```bash
cp .env.example .env
docker compose up -d --build
```

Ajuste o `.env` antes de subir. A aplicação fica em http://localhost:3000.

No Kubernetes:

```bash
kind create cluster --config k8s/kind-cluster.yaml
kubectl apply -f k8s/0*.yaml
```

O HPA precisa do metrics-server instalado no cluster.

## Projeto original

A aplicação foi feita por [Victor Hugo](https://github.com/victorfreire7), [Isabella Cardoso](https://github.com/isacardosods), [Pietro Sousa](https://github.com/pietrooliveira17), [Ryan Santos](https://github.com/darkboat4), [Mariana Mota](https://github.com/10121974) e [Marcus Alberes](https://github.com/YoniAlice). O repositório original está em https://github.com/victorfreire7/facil-solidario e a licença continua a mesma, Apache 2.0.
