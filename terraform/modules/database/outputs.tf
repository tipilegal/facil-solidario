output "endereco" {
  value = docker_container.mysql.name
}

output "porta" {
  value = var.porta_banco
}

output "rede" {
  value = docker_network.interna.name
}

output "porta_interna" {
  value = 3306
}
