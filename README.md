# orion-platform

AWS infrastructure for the Orion platform (staging environment).

## Structure

```
.
├── main.tf / variables.tf / outputs.tf / versions.tf
└── modules/
    ├── network/            # VPC, subnets, security groups
    ├── kms/                # KMS key
    ├── iam/                # EKS roles, CI user, support role
    ├── eks/                # EKS cluster, node group, OIDC/IRSA
    ├── ecr/                # container image repository
    ├── storage/            # S3, RDS PostgreSQL, ElastiCache Redis, secrets
    ├── aurora/             # Aurora MySQL reporting database
    ├── cache/              # Redis cluster for background jobs, Memcached
    ├── search/             # OpenSearch log domain
    ├── efs/                # shared file system
    ├── bastion/            # bastion host for ops access
    ├── messaging/          # SQS, SNS
    ├── lambda/             # API Lambda
    ├── alb/                # Application Load Balancer
    ├── cdn/                # CloudFront + S3 for the frontend
    ├── security-baseline/  # CloudTrail, GuardDuty, account settings
    └── k8s-workloads/      # Kubernetes resources (RBAC, app, log agent)
```

## Usage

```bash
terraform init
terraform plan
```
