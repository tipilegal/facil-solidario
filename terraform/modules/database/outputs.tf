output "endereco" {
  value = aws_db_instance.principal.address
}

output "porta" {
  value = aws_db_instance.principal.port
}
