locals {
  ##############################################################################
  # Naming
  # Pattern: rohanmatre-{environment}-{region}-vpc
  # Example: rohanmatre-dev-ap-south-1-vpc
  ##############################################################################
  local_name = "rohanmatre-${var.environment}-${var.region}-vpc"
  name       = var.name == null ? local.local_name : var.name

  ##############################################################################
  # Availability Zones
  # Auto-derive from region if not provided
  # ap-south-1 → ["ap-south-1a", "ap-south-1b", "ap-south-1c"]
  ##############################################################################
  azs = length(var.azs) > 0 ? var.azs : [
    "${var.region}a",
    "${var.region}b",
    "${var.region}c"
  ]

  ##############################################################################
  # NAT Gateway — Environment-Aware Logic
  #
  # dev/stage → single NAT GW (saves cost ~$32/month per extra GW)
  # prod      → one NAT GW per AZ (high availability, no single point of failure)
  #
  # EXAM NOTE: NAT Gateway is managed by AWS (no patching needed)
  #            NAT Instance = EC2 you manage yourself (cheaper but more work)
  ##############################################################################
  is_prod                = var.environment == "prod"
  single_nat_gateway     = local.is_prod ? false : true
  one_nat_gateway_per_az = local.is_prod ? true : false

  ##############################################################################
  # Flow Logs — Enable in prod automatically
  # EXAM NOTE: Flow logs capture: source IP, dest IP, port, protocol, action
  #            They do NOT capture packet content
  ##############################################################################
  enable_flow_log                      = local.is_prod ? true : var.enable_flow_log
  create_flow_log_cloudwatch_log_group = local.is_prod ? true : var.create_flow_log_cloudwatch_log_group
  create_flow_log_cloudwatch_iam_role  = local.is_prod ? true : var.create_flow_log_cloudwatch_iam_role

  ##############################################################################
  # Database Subnet Group
  # Only create if database_subnets are provided
  ##############################################################################
  create_database_subnet_group = length(var.database_subnets) > 0 ? var.create_database_subnet_group : false

  ##############################################################################
  # Common Tags — Applied to every single resource
  # Owner and GitHubRepo enable cost tracking and audit
  ##############################################################################
  common_tags = {
    Environment = var.environment
    Owner       = "rohanmatre"
    GitHubRepo  = "terraform-rohanmatre-vpc"
    ManagedBy   = "terraform"
  }

  tags = merge(local.common_tags, var.tags, { Name = local.name })
}
