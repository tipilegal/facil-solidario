variable "nome_projeto" {
  type = string
}

variable "id_subredes" {
  type = list(string)
}

variable "id_grupo_seguranca" {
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
