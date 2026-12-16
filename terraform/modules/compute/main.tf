resource "aws_key_pair" "acesso" {
  key_name   = "${var.nome_projeto}-chave"
  public_key = file("${path.root}/chaves/id_rsa.pub")
}

resource "aws_instance" "aplicacao" {
  ami                    = "ami-0c7217cdde317cfec"
  instance_type          = var.tipo_instancia
  subnet_id              = var.id_subrede
  vpc_security_group_ids = [var.id_grupo_seguranca]
  key_name               = aws_key_pair.acesso.key_name

  tags = {
    Name = "${var.nome_projeto}-app"
  }
}
