variable "env" {}

variable "private_subnet_ids" {
  type = list(string)
}

variable "db_username" {}

variable "db_password" {
  sensitive = true
}