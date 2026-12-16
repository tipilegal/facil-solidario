resource "aws_db_subnet_group" "principal" {
  name       = "${var.nome_projeto}-subredes-banco"
  subnet_ids = var.id_subredes
}

resource "aws_db_instance" "principal" {
  identifier             = "${var.nome_projeto}-mysql"
  engine                 = "mysql"
  engine_version         = "8.0"
  instance_class         = "db.t3.micro"
  allocated_storage      = 20
  db_name                = var.nome_banco
  username               = var.usuario_banco
  password               = var.senha_banco
  db_subnet_group_name   = aws_db_subnet_group.principal.name
  vpc_security_group_ids = [var.id_grupo_seguranca]
  skip_final_snapshot    = true

  tags = {
    Name = "${var.nome_projeto}-mysql"
  }
}
