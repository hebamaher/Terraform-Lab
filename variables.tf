variable "region" {}
variable "env" {}

variable "vpc_cidr" {}
variable "public_subnet_1_cidr" {}
variable "private_subnet_1_cidr" {}
variable "public_subnet_2_cidr" {}
variable "private_subnet_2_cidr" {}

variable "availability_zone_1" {}
variable "availability_zone_2" {}

variable "key_name" {}

variable "ami_id" {
  default = "ami-0c02fb55956c7d316"
}

variable "db_username" {}
variable "db_password" {sensitive = true}

variable "sender_email" {}

variable "receiver_email" {}