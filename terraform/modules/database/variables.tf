variable "nome_projeto" {
  type = string
}

variable "nome_banco" {
  type = string
}

variable "usuario_banco" {
  type = string
}

variable "senha_banco" {
  type      = string
  sensitive = true
}

variable "porta_banco" {
  type    = number
  default = 3307
}
