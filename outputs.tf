################################################################################
# VPC Core
# These 3 outputs are consumed by almost every other wrapper
################################################################################

output "vpc_id" {
  description = "ID of the VPC — consumed by SG, EC2, RDS, Lambda, ALB wrappers"
  value       = module.vpc.vpc_id
}

output "vpc_arn" {
  description = "ARN of the VPC"
  value       = module.vpc.vpc_arn
}

output "vpc_cidr_block" {
  description = "Primary CIDR block of the VPC"
  value       = module.vpc.vpc_cidr_block
}

output "vpc_secondary_cidr_blocks" {
  description = "List of secondary CIDR blocks of the VPC"
  value       = module.vpc.vpc_secondary_cidr_blocks
}

output "vpc_owner_id" {
  description = "AWS Account ID that owns the VPC"
  value       = module.vpc.vpc_owner_id
}

output "vpc_main_route_table_id" {
  description = "ID of the main route table associated with the VPC"
  value       = module.vpc.vpc_main_route_table_id
}

output "vpc_enable_dns_support" {
  description = "Whether the VPC has DNS support enabled"
  value       = module.vpc.vpc_enable_dns_support
}

output "vpc_enable_dns_hostnames" {
  description = "Whether the VPC has DNS hostnames enabled"
  value       = module.vpc.vpc_enable_dns_hostnames
}

################################################################################
# Subnets — Public
# Consumed by: ALB wrapper (load balancers live in public subnets)
################################################################################

output "public_subnet_ids" {
  description = "List of public subnet IDs — used by ALB wrapper"
  value       = module.vpc.public_subnets
}

output "public_subnet_arns" {
  description = "List of public subnet ARNs"
  value       = module.vpc.public_subnet_arns
}

output "public_subnets_cidr_blocks" {
  description = "List of CIDR blocks of public subnets"
  value       = module.vpc.public_subnets_cidr_blocks
}

output "public_route_table_ids" {
  description = "List of public route table IDs"
  value       = module.vpc.public_route_table_ids
}

################################################################################
# Subnets — Private
# Consumed by: EC2, ASG, Lambda, ECS wrappers
################################################################################

output "private_subnet_ids" {
  description = "List of private subnet IDs — used by EC2, Lambda, ASG wrappers"
  value       = module.vpc.private_subnets
}

output "private_subnet_arns" {
  description = "List of private subnet ARNs"
  value       = module.vpc.private_subnet_arns
}

output "private_subnets_cidr_blocks" {
  description = "List of CIDR blocks of private subnets"
  value       = module.vpc.private_subnets_cidr_blocks
}

output "private_route_table_ids" {
  description = "List of private route table IDs"
  value       = module.vpc.private_route_table_ids
}

################################################################################
# Subnets — Database
# Consumed by: RDS wrapper, ElastiCache wrapper
################################################################################

output "database_subnet_ids" {
  description = "List of database subnet IDs — used by RDS wrapper"
  value       = module.vpc.database_subnets
}

output "database_subnet_arns" {
  description = "List of database subnet ARNs"
  value       = module.vpc.database_subnet_arns
}

output "database_subnets_cidr_blocks" {
  description = "List of CIDR blocks of database subnets"
  value       = module.vpc.database_subnets_cidr_blocks
}

output "database_subnet_group" {
  description = "ID of the RDS database subnet group"
  value       = module.vpc.database_subnet_group
}

output "database_subnet_group_name" {
  description = "Name of the RDS database subnet group — used directly by RDS wrapper"
  value       = module.vpc.database_subnet_group_name
}

output "database_route_table_ids" {
  description = "List of database route table IDs"
  value       = module.vpc.database_route_table_ids
}

################################################################################
# Subnets — Intra (no internet, used for Lambda internal traffic)
################################################################################

output "intra_subnet_ids" {
  description = "List of intra subnet IDs (no internet access)"
  value       = module.vpc.intra_subnets
}

output "intra_subnets_cidr_blocks" {
  description = "List of CIDR blocks of intra subnets"
  value       = module.vpc.intra_subnets_cidr_blocks
}

output "intra_route_table_ids" {
  description = "List of intra route table IDs"
  value       = module.vpc.intra_route_table_ids
}

################################################################################
# Subnets — ElastiCache
################################################################################

output "elasticache_subnet_ids" {
  description = "List of ElastiCache subnet IDs"
  value       = module.vpc.elasticache_subnets
}

output "elasticache_subnet_group" {
  description = "ID of the ElastiCache subnet group"
  value       = module.vpc.elasticache_subnet_group
}

output "elasticache_subnet_group_name" {
  description = "Name of the ElastiCache subnet group"
  value       = module.vpc.elasticache_subnet_group_name
}

################################################################################
# NAT Gateway
################################################################################

output "nat_gateway_ids" {
  description = "List of NAT Gateway IDs"
  value       = module.vpc.natgw_ids
}

output "nat_public_ips" {
  description = "Public Elastic IPs of NAT Gateways — whitelist these in external firewalls"
  value       = module.vpc.nat_public_ips
}

output "nat_ids" {
  description = "List of allocation IDs of Elastic IPs for NAT Gateways"
  value       = module.vpc.nat_ids
}

################################################################################
# Internet Gateway
################################################################################

output "igw_id" {
  description = "ID of the Internet Gateway"
  value       = module.vpc.igw_id
}

output "igw_arn" {
  description = "ARN of the Internet Gateway"
  value       = module.vpc.igw_arn
}

################################################################################
# Default Resources
################################################################################

output "default_security_group_id" {
  description = "ID of the default security group"
  value       = module.vpc.default_security_group_id
}

output "default_network_acl_id" {
  description = "ID of the default network ACL"
  value       = module.vpc.default_network_acl_id
}

output "default_route_table_id" {
  description = "ID of the default route table"
  value       = module.vpc.default_route_table_id
}

################################################################################
# VPC Flow Logs
################################################################################

output "vpc_flow_log_id" {
  description = "ID of the VPC Flow Log resource"
  value       = module.vpc.vpc_flow_log_id
}

output "vpc_flow_log_destination_arn" {
  description = "ARN of the destination for VPC Flow Logs"
  value       = module.vpc.vpc_flow_log_destination_arn
}

output "vpc_flow_log_destination_type" {
  description = "Type of destination for VPC Flow Logs"
  value       = module.vpc.vpc_flow_log_destination_type
}

output "vpc_flow_log_cloudwatch_iam_role_arn" {
  description = "ARN of the IAM role used for VPC Flow Logs to CloudWatch"
  value       = module.vpc.vpc_flow_log_cloudwatch_iam_role_arn
}

################################################################################
# VPN Gateway
################################################################################

output "vgw_id" {
  description = "ID of the VPN Gateway"
  value       = module.vpc.vgw_id
}

output "vgw_arn" {
  description = "ARN of the VPN Gateway"
  value       = module.vpc.vgw_arn
}

################################################################################
# Customer Gateway
################################################################################

output "cgw_ids" {
  description = "List of Customer Gateway IDs"
  value       = module.vpc.cgw_ids
}

output "cgw_arns" {
  description = "List of Customer Gateway ARNs"
  value       = module.vpc.cgw_arns
}

################################################################################
# AZs (useful for downstream modules to know which AZs are in use)
################################################################################

output "azs" {
  description = "List of availability zones used by this VPC"
  value       = local.azs
}

################################################################################
# Wrapper Metadata (useful for debugging and audit)
################################################################################

output "vpc_name" {
  description = "Name of the VPC as applied"
  value       = local.name
}

output "environment" {
  description = "Environment this VPC was deployed in"
  value       = var.environment
}
