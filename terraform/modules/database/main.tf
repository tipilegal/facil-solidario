# O RDS e um recurso pago no LocalStack, entao o banco sobe como container.
# A rede e os grupos de seguranca continuam vindo do modulo network.

resource "docker_image" "mysql" {
  name = "mysql:8.0"
}

resource "docker_volume" "dados" {
  name = "${var.nome_projeto}-dados-mysql"
}

resource "docker_network" "interna" {
  name = "${var.nome_projeto}-rede"
}

resource "docker_container" "mysql" {
  name    = "${var.nome_projeto}-mysql"
  image   = docker_image.mysql.image_id
  restart = "unless-stopped"

  command = ["--default-authentication-plugin=mysql_native_password"]

  env = [
    "MYSQL_DATABASE=${var.nome_banco}",
    "MYSQL_USER=${var.usuario_banco}",
    "MYSQL_PASSWORD=${var.senha_banco}",
    "MYSQL_ROOT_PASSWORD=${var.senha_banco}",
  ]

  networks_advanced {
    name = docker_network.interna.name
  }

  ports {
    internal = 3306
    external = var.porta_banco
  }

  volumes {
    volume_name    = docker_volume.dados.name
    container_path = "/var/lib/mysql"
  }

  healthcheck {
    test     = ["CMD", "mysqladmin", "ping", "-h", "127.0.0.1"]
    interval = "10s"
    timeout  = "5s"
    retries  = 10
  }
}
