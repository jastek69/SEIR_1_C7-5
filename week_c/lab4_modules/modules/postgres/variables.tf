variable "name" {
  type = string
}

variable "region" {
  type = string
}

variable "network" {
  type = string
}

variable "db_version" {
  type    = string
  default = "POSTGRES_14"
}

variable "db_tier" {
  type    = string
  default = "db-f1-micro"
}

variable "db_name" {
  type = string
}

variable "db_users" {
  description = "Map of db username => password"
  type = map(string)
  sensitive   = true
}