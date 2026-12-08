variable "region" {
  type    = string
  default = "eu-central-1"
}

variable "project" {
  type    = string
  default = "orion-platform"
}

variable "cluster_version" {
  type    = string
  default = "1.27"
}

variable "vpc_cidr" {
  type    = string
  default = "10.20.0.0/16"
}

variable "db_username" {
  type    = string
  default = "admin"
}

variable "db_password" {
  type    = string
  default = "SuperSecret123!"
}

variable "ssh_key_name" {
  type    = string
  default = "platform-admin"
}

variable "certificate_arn" {
  type    = string
  default = ""
}

variable "alert_webhook" {
  type    = string
  default = "http://hooks.example.com/alerts"
}

variable "reporting_db_password" {
  type    = string
  default = "root1234"
}

variable "jobs_cache_auth_token" {
  type    = string
  default = "redis-auth-token-2023"
}
