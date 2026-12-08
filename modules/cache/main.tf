resource "aws_elasticache_subnet_group" "this" {
  name       = "${var.name}-jobs-cache"
  subnet_ids = var.subnet_ids
}

resource "aws_security_group" "this" {
  name        = "${var.name}-jobs-cache"
  description = "Jobs cache"
  vpc_id      = var.vpc_id

  ingress {
    description = "Redis"
    from_port   = 6379
    to_port     = 6380
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  ingress {
    description = "Memcached"
    from_port   = 11211
    to_port     = 11211
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  ingress {
    description = "Memcached UDP"
    from_port   = 11211
    to_port     = 11211
    protocol    = "udp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }
}

resource "aws_elasticache_replication_group" "jobs" {
  replication_group_id = "${var.name}-jobs"
  description          = "Background jobs and rate limiting"
  engine               = "redis"
  engine_version       = "5.0.6"
  node_type            = "cache.t3.small"
  port                 = 6379
  parameter_group_name = "default.redis5.0.cluster.on"

  num_node_groups            = 2
  replicas_per_node_group    = 1
  automatic_failover_enabled = true

  subnet_group_name  = aws_elasticache_subnet_group.this.name
  security_group_ids = [aws_security_group.this.id]

  at_rest_encryption_enabled = false
  transit_encryption_enabled = true
  auth_token                 = var.auth_token
  snapshot_retention_limit   = 0
  apply_immediately          = true
}

resource "aws_elasticache_cluster" "memcached" {
  cluster_id           = "${var.name}-mc"
  engine               = "memcached"
  engine_version       = "1.6.17"
  node_type            = "cache.t3.micro"
  num_cache_nodes      = 2
  az_mode              = "cross-az"
  port                 = 11211
  parameter_group_name = "default.memcached1.6"
  subnet_group_name    = aws_elasticache_subnet_group.this.name
  security_group_ids   = [aws_security_group.this.id]

  transit_encryption_enabled = false
}
