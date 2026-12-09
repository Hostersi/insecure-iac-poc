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

output "reporting_db_endpoint" {
  value = module.aurora.endpoint
}

output "jobs_redis_endpoint" {
  value = module.cache.redis_configuration_endpoint
}

output "jobs_redis_url" {
  value = "rediss://:${var.jobs_cache_auth_token}@${module.cache.redis_configuration_endpoint}:6379"
}

output "search_endpoint" {
  value = module.search.endpoint
}

output "bastion_ip" {
  value = module.bastion.public_ip
}

output "shared_fs_id" {
  value = module.efs.file_system_id
}

output "frontend_url" {
  value = "http://${module.cdn.domain_name}"
}
