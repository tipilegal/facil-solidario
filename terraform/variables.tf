variable "nome_projeto" {
  type    = string
  default = "facil-solidario"
}

variable "regiao" {
  type    = string
  default = "us-east-1"
}

variable "endpoint_localstack" {
  type    = string
  default = "http://localhost:4566"
}

variable "cidr_vpc" {
  type    = string
  default = "10.20.0.0/16"
}

variable "cidr_subrede_publica" {
  type    = string
  default = "10.20.1.0/24"
}

variable "cidr_subrede_privada" {
  type    = string
  default = "10.20.2.0/24"
}

variable "tipo_instancia" {
  type    = string
  default = "t3.small"
}

variable "porta_aplicacao" {
  type    = number
  default = 3000
}

variable "nome_banco" {
  type    = string
  default = "facil_solidario"
}

variable "usuario_banco" {
  type    = string
  default = "facil"
}

variable "senha_banco" {
  type      = string
  sensitive = true
}
