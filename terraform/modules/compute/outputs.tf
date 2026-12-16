output "id_instancia" {
  value = aws_instance.aplicacao.id
}

output "ip_publico" {
  value = aws_instance.aplicacao.public_ip
}
