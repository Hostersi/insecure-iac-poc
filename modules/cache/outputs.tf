output "redis_configuration_endpoint" {
  value = aws_elasticache_replication_group.jobs.configuration_endpoint_address
}

output "memcached_endpoint" {
  value = aws_elasticache_cluster.memcached.configuration_endpoint
}
