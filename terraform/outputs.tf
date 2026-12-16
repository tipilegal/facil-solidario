output "ip_aplicacao" {
  value = module.compute.ip_publico
}

output "endereco_banco" {
  value = module.database.endereco
}

output "porta_banco" {
  value = module.database.porta
}

output "nome_banco" {
  value = var.nome_banco
}

output "usuario_banco" {
  value = var.usuario_banco
}

output "porta_aplicacao" {
  value = var.porta_aplicacao
}
