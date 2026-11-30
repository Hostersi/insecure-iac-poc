output "cluster_endpoint" {
  value = module.eks.cluster_endpoint
}

output "ci_access_key_id" {
  value = module.iam.ci_access_key_id
}

output "ci_secret_access_key" {
  value = module.iam.ci_secret_access_key
}

output "db_endpoint" {
  value = module.storage.db_address
}

output "db_connection_string" {
  value = "postgresql://${var.db_username}:${var.db_password}@${module.storage.db_address}:5432/postgres"
}

output "api_url" {
  value = module.lambda.function_url
}

output "alb_dns_name" {
  value = module.alb.dns_name
}
