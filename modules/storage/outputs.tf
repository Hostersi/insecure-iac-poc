output "artifacts_bucket_id" {
  value = aws_s3_bucket.artifacts.id
}

output "logs_bucket_id" {
  value = aws_s3_bucket.logs.id
}

output "db_address" {
  value = aws_db_instance.this.address
}

output "redis_endpoint" {
  value = aws_elasticache_replication_group.this.primary_endpoint_address
}
