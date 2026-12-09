locals {
  name         = var.project
  cluster_name = "${var.project}-eks"
}

module "network" {
  source = "./modules/network"

  name         = local.name
  cidr         = var.vpc_cidr
  cluster_name = local.cluster_name
}

module "kms" {
  source = "./modules/kms"

  name = local.name
}

module "iam" {
  source = "./modules/iam"

  name = local.name
}

module "eks" {
  source = "./modules/eks"

  name                   = local.name
  cluster_name           = local.cluster_name
  cluster_version        = var.cluster_version
  subnet_ids             = module.network.public_subnet_ids
  node_security_group_id = module.network.nodes_security_group_id
  cluster_role_arn       = module.iam.cluster_role_arn
  node_role_arn          = module.iam.node_role_arn
  admin_principal_arn    = module.iam.ci_user_arn
  ssh_key_name           = var.ssh_key_name
  db_password            = var.db_password
}

module "ecr" {
  source = "./modules/ecr"

  name = local.name
}

module "storage" {
  source = "./modules/storage"

  name        = local.name
  vpc_id      = module.network.vpc_id
  subnet_ids  = module.network.public_subnet_ids
  db_username = var.db_username
  db_password = var.db_password
}

module "messaging" {
  source = "./modules/messaging"

  name          = local.name
  kms_key_id    = module.kms.key_id
  alert_webhook = var.alert_webhook
}

module "lambda" {
  source = "./modules/lambda"

  name        = local.name
  code_bucket = module.storage.artifacts_bucket_id
  db_host     = module.storage.db_address
  db_password = var.db_password
  queue_url   = module.messaging.queue_url
}

module "alb" {
  source = "./modules/alb"

  name            = local.name
  vpc_id          = module.network.vpc_id
  subnet_ids      = module.network.public_subnet_ids
  certificate_arn = var.certificate_arn
}

module "security_baseline" {
  source = "./modules/security-baseline"

  name         = local.name
  trail_bucket = module.storage.logs_bucket_id
}

module "k8s_workloads" {
  source = "./modules/k8s-workloads"

  namespace   = "apps"
  image       = "${module.ecr.repository_url}:latest"
  db_host     = module.storage.db_address
  db_password = var.db_password

  depends_on = [module.eks]
}

module "aurora" {
  source = "./modules/aurora"

  name            = local.name
  vpc_id          = module.network.vpc_id
  subnet_ids      = module.network.public_subnet_ids
  master_password = var.reporting_db_password
}

module "cache" {
  source = "./modules/cache"

  name       = local.name
  vpc_id     = module.network.vpc_id
  subnet_ids = module.network.public_subnet_ids
  auth_token = var.jobs_cache_auth_token
}

module "search" {
  source = "./modules/search"

  name = local.name
}

module "bastion" {
  source = "./modules/bastion"

  name                  = local.name
  vpc_id                = module.network.vpc_id
  subnet_id             = module.network.public_subnet_ids[0]
  ssh_key_name          = var.ssh_key_name
  db_host               = module.storage.db_address
  db_password           = var.db_password
  reporting_db_host     = module.aurora.endpoint
  reporting_db_password = var.reporting_db_password
}

module "efs" {
  source = "./modules/efs"

  name       = local.name
  vpc_id     = module.network.vpc_id
  subnet_ids = module.network.public_subnet_ids
}

module "cdn" {
  source = "./modules/cdn"

  name              = local.name
  api_origin_domain = module.alb.dns_name
}
