resource "aws_vpc" "principal" {
  cidr_block = var.cidr_vpc

  tags = {
    Name = "${var.nome_projeto}-vpc"
  }
}

resource "aws_internet_gateway" "principal" {
  vpc_id = aws_vpc.principal.id

  tags = {
    Name = "${var.nome_projeto}-igw"
  }
}

resource "aws_subnet" "publica" {
  vpc_id                  = aws_vpc.principal.id
  cidr_block              = var.cidr_subrede_publica
  availability_zone       = "us-east-1a"
  map_public_ip_on_launch = true

  tags = {
    Name = "${var.nome_projeto}-subrede-publica"
  }
}

resource "aws_subnet" "privada" {
  vpc_id            = aws_vpc.principal.id
  cidr_block        = var.cidr_subrede_privada
  availability_zone = "us-east-1b"

  tags = {
    Name = "${var.nome_projeto}-subrede-privada"
  }
}

resource "aws_route_table" "publica" {
  vpc_id = aws_vpc.principal.id

  route {
    cidr_block = "0.0.0.0/0"
    gateway_id = aws_internet_gateway.principal.id
  }

  tags = {
    Name = "${var.nome_projeto}-rota-publica"
  }
}

resource "aws_route_table_association" "publica" {
  subnet_id      = aws_subnet.publica.id
  route_table_id = aws_route_table.publica.id
}

resource "aws_security_group" "aplicacao" {
  name        = "${var.nome_projeto}-sg-aplicacao"
  description = "SSH para o Ansible e HTTP para a aplicacao"
  vpc_id      = aws_vpc.principal.id

  ingress {
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  ingress {
    from_port   = var.porta_aplicacao
    to_port     = var.porta_aplicacao
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name = "${var.nome_projeto}-sg-aplicacao"
  }
}

resource "aws_security_group" "banco" {
  name        = "${var.nome_projeto}-sg-banco"
  description = "MySQL liberado apenas dentro da VPC"
  vpc_id      = aws_vpc.principal.id

  ingress {
    from_port   = 3306
    to_port     = 3306
    protocol    = "tcp"
    cidr_blocks = [var.cidr_vpc]
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name = "${var.nome_projeto}-sg-banco"
  }
}
