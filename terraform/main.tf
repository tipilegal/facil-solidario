module "network" {
  source = "./modules/network"

  nome_projeto         = var.nome_projeto
  cidr_vpc             = var.cidr_vpc
  cidr_subrede_publica = var.cidr_subrede_publica
  cidr_subrede_privada = var.cidr_subrede_privada
  porta_aplicacao      = var.porta_aplicacao
}

module "database" {
  source = "./modules/database"

  nome_projeto       = var.nome_projeto
  id_subredes        = [module.network.id_subrede_privada, module.network.id_subrede_publica]
  id_grupo_seguranca = module.network.id_grupo_seguranca_banco
  nome_banco         = var.nome_banco
  usuario_banco      = var.usuario_banco
  senha_banco        = var.senha_banco
}

module "compute" {
  source = "./modules/compute"

  nome_projeto       = var.nome_projeto
  id_subrede         = module.network.id_subrede_publica
  id_grupo_seguranca = module.network.id_grupo_seguranca_aplicacao
  tipo_instancia     = var.tipo_instancia
}
