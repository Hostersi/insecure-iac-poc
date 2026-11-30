variable "name" {
  type = string
}

variable "cluster_name" {
  type = string
}

variable "cluster_version" {
  type = string
}

variable "subnet_ids" {
  type = list(string)
}

variable "node_security_group_id" {
  type = string
}

variable "cluster_role_arn" {
  type = string
}

variable "node_role_arn" {
  type = string
}

variable "admin_principal_arn" {
  type = string
}

variable "ssh_key_name" {
  type = string
}

variable "db_password" {
  type = string
}
