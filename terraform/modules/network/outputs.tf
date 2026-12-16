output "id_subrede_publica" {
  value = aws_subnet.publica.id
}

output "id_subrede_privada" {
  value = aws_subnet.privada.id
}

output "id_grupo_seguranca_aplicacao" {
  value = aws_security_group.aplicacao.id
}

output "id_grupo_seguranca_banco" {
  value = aws_security_group.banco.id
}
