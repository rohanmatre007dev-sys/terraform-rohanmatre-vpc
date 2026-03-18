################################################################################
# Wrapper calls the official upstream module
# Source: terraform-aws-modules/vpc/aws
# Docs:   https://registry.terraform.io/modules/terraform-aws-modules/vpc/aws
#
# This wrapper adds:
#   - Auto naming:    rohanmatre-{env}-{region}-vpc
#   - Auto tagging:   Environment, Owner, GitHubRepo, ManagedBy
#   - Env-aware NAT:  single in dev, one-per-AZ in prod
#   - Env-aware logs: flow logs auto-enabled in prod
#   - Safe defaults:  DNS enabled, IGW created, sensible CIDRs
################################################################################

module "vpc" {
  source  = "terraform-aws-modules/vpc/aws"
  version = ">= 6.0, <= 6.6.0"

  ##############################################################################
  # General
  ##############################################################################
  create_vpc = var.create
  name       = local.name
  region     = var.region
  tags       = local.tags
  vpc_tags   = var.vpc_tags

  ##############################################################################
  # VPC Core
  # EXAM: CIDR cannot be changed after VPC creation
  # EXAM: DNS hostnames required for RDS, EKS, Route53 private zones
  ##############################################################################
  cidr                                 = var.cidr
  enable_dns_hostnames                 = var.enable_dns_hostnames
  enable_dns_support                   = var.enable_dns_support
  enable_ipv6                          = var.enable_ipv6
  enable_network_address_usage_metrics = var.enable_network_address_usage_metrics
  instance_tenancy                     = var.instance_tenancy
  secondary_cidr_blocks                = var.secondary_cidr_blocks

  ##############################################################################
  # Availability Zones
  # Auto-derived from region in locals if not provided
  # ap-south-1 → ["ap-south-1a", "ap-south-1b", "ap-south-1c"]
  ##############################################################################
  azs = local.azs

  ##############################################################################
  # Public Subnets
  # EXAM: Public subnet = has route to Internet Gateway
  # EXAM: map_public_ip_on_launch = auto-assign public IP to EC2 instances
  ##############################################################################
  map_public_ip_on_launch                                      = var.map_public_ip_on_launch
  public_subnet_assign_ipv6_address_on_creation                = var.public_subnet_assign_ipv6_address_on_creation
  public_subnet_enable_dns64                                   = var.public_subnet_enable_dns64
  public_subnet_enable_resource_name_dns_a_record_on_launch    = var.public_subnet_enable_resource_name_dns_a_record_on_launch
  public_subnet_enable_resource_name_dns_aaaa_record_on_launch = var.public_subnet_enable_resource_name_dns_aaaa_record_on_launch
  public_subnet_ipv6_native                                    = var.public_subnet_ipv6_native
  public_subnet_ipv6_prefixes                                  = var.public_subnet_ipv6_prefixes
  public_subnet_names                                          = var.public_subnet_names
  public_subnet_private_dns_hostname_type_on_launch            = var.public_subnet_private_dns_hostname_type_on_launch
  public_subnet_suffix                                         = var.public_subnet_suffix
  public_subnet_tags                                           = var.public_subnet_tags
  public_subnet_tags_per_az                                    = var.public_subnet_tags_per_az
  public_subnets                                               = var.public_subnets

  ##############################################################################
  # Private Subnets
  # EXAM: Private subnet = no direct route to IGW
  # EXAM: Uses NAT Gateway for outbound internet access
  ##############################################################################
  private_subnet_assign_ipv6_address_on_creation                = var.private_subnet_assign_ipv6_address_on_creation
  private_subnet_enable_dns64                                   = var.private_subnet_enable_dns64
  private_subnet_enable_resource_name_dns_a_record_on_launch    = var.private_subnet_enable_resource_name_dns_a_record_on_launch
  private_subnet_enable_resource_name_dns_aaaa_record_on_launch = var.private_subnet_enable_resource_name_dns_aaaa_record_on_launch
  private_subnet_ipv6_native                                    = var.private_subnet_ipv6_native
  private_subnet_ipv6_prefixes                                  = var.private_subnet_ipv6_prefixes
  private_subnet_names                                          = var.private_subnet_names
  private_subnet_private_dns_hostname_type_on_launch            = var.private_subnet_private_dns_hostname_type_on_launch
  private_subnet_suffix                                         = var.private_subnet_suffix
  private_subnet_tags                                           = var.private_subnet_tags
  private_subnet_tags_per_az                                    = var.private_subnet_tags_per_az
  private_subnets                                               = var.private_subnets

  ##############################################################################
  # Database Subnets
  # EXAM: DB subnets should be isolated — no NAT, no IGW route by default
  # EXAM: Multi-AZ RDS requires subnets in at least 2 AZs
  # Consumed by: rohanmatre-rds-wrapper (database_subnet_group_name output)
  ##############################################################################
  create_database_internet_gateway_route                         = var.create_database_internet_gateway_route
  create_database_nat_gateway_route                              = var.create_database_nat_gateway_route
  create_database_subnet_group                                   = local.create_database_subnet_group
  create_database_subnet_route_table                             = var.create_database_subnet_route_table
  database_acl_tags                                              = var.database_acl_tags
  database_dedicated_network_acl                                 = var.database_dedicated_network_acl
  database_inbound_acl_rules                                     = var.database_inbound_acl_rules
  database_outbound_acl_rules                                    = var.database_outbound_acl_rules
  database_route_table_tags                                      = var.database_route_table_tags
  database_subnet_assign_ipv6_address_on_creation                = var.database_subnet_assign_ipv6_address_on_creation
  database_subnet_enable_dns64                                   = var.database_subnet_enable_dns64
  database_subnet_enable_resource_name_dns_a_record_on_launch    = var.database_subnet_enable_resource_name_dns_a_record_on_launch
  database_subnet_enable_resource_name_dns_aaaa_record_on_launch = var.database_subnet_enable_resource_name_dns_aaaa_record_on_launch
  database_subnet_group_name                                     = var.database_subnet_group_name
  database_subnet_group_tags                                     = var.database_subnet_group_tags
  database_subnet_ipv6_native                                    = var.database_subnet_ipv6_native
  database_subnet_ipv6_prefixes                                  = var.database_subnet_ipv6_prefixes
  database_subnet_names                                          = var.database_subnet_names
  database_subnet_private_dns_hostname_type_on_launch            = var.database_subnet_private_dns_hostname_type_on_launch
  database_subnet_suffix                                         = var.database_subnet_suffix
  database_subnet_tags                                           = var.database_subnet_tags
  database_subnets                                               = var.database_subnets

  ##############################################################################
  # Intra Subnets
  # EXAM: No internet access at all (no NAT, no IGW)
  # Use case: Lambda functions that only need internal VPC resources
  ##############################################################################
  intra_acl_tags                                              = var.intra_acl_tags
  intra_dedicated_network_acl                                 = var.intra_dedicated_network_acl
  intra_inbound_acl_rules                                     = var.intra_inbound_acl_rules
  intra_outbound_acl_rules                                    = var.intra_outbound_acl_rules
  intra_route_table_tags                                      = var.intra_route_table_tags
  intra_subnet_assign_ipv6_address_on_creation                = var.intra_subnet_assign_ipv6_address_on_creation
  intra_subnet_enable_dns64                                   = var.intra_subnet_enable_dns64
  intra_subnet_enable_resource_name_dns_a_record_on_launch    = var.intra_subnet_enable_resource_name_dns_a_record_on_launch
  intra_subnet_enable_resource_name_dns_aaaa_record_on_launch = var.intra_subnet_enable_resource_name_dns_aaaa_record_on_launch
  intra_subnet_ipv6_native                                    = var.intra_subnet_ipv6_native
  intra_subnet_ipv6_prefixes                                  = var.intra_subnet_ipv6_prefixes
  intra_subnet_names                                          = var.intra_subnet_names
  intra_subnet_private_dns_hostname_type_on_launch            = var.intra_subnet_private_dns_hostname_type_on_launch
  intra_subnet_suffix                                         = var.intra_subnet_suffix
  intra_subnet_tags                                           = var.intra_subnet_tags
  intra_subnets                                               = var.intra_subnets

  ##############################################################################
  # ElastiCache Subnets
  ##############################################################################
  create_elasticache_subnet_group                                   = var.create_elasticache_subnet_group
  create_elasticache_subnet_route_table                             = var.create_elasticache_subnet_route_table
  elasticache_acl_tags                                              = var.elasticache_acl_tags
  elasticache_dedicated_network_acl                                 = var.elasticache_dedicated_network_acl
  elasticache_inbound_acl_rules                                     = var.elasticache_inbound_acl_rules
  elasticache_outbound_acl_rules                                    = var.elasticache_outbound_acl_rules
  elasticache_route_table_tags                                      = var.elasticache_route_table_tags
  elasticache_subnet_assign_ipv6_address_on_creation                = var.elasticache_subnet_assign_ipv6_address_on_creation
  elasticache_subnet_enable_dns64                                   = var.elasticache_subnet_enable_dns64
  elasticache_subnet_enable_resource_name_dns_a_record_on_launch    = var.elasticache_subnet_enable_resource_name_dns_a_record_on_launch
  elasticache_subnet_enable_resource_name_dns_aaaa_record_on_launch = var.elasticache_subnet_enable_resource_name_dns_aaaa_record_on_launch
  elasticache_subnet_group_name                                     = var.elasticache_subnet_group_name
  elasticache_subnet_group_tags                                     = var.elasticache_subnet_group_tags
  elasticache_subnet_ipv6_native                                    = var.elasticache_subnet_ipv6_native
  elasticache_subnet_ipv6_prefixes                                  = var.elasticache_subnet_ipv6_prefixes
  elasticache_subnet_names                                          = var.elasticache_subnet_names
  elasticache_subnet_private_dns_hostname_type_on_launch            = var.elasticache_subnet_private_dns_hostname_type_on_launch
  elasticache_subnet_suffix                                         = var.elasticache_subnet_suffix
  elasticache_subnet_tags                                           = var.elasticache_subnet_tags
  elasticache_subnets                                               = var.elasticache_subnets

  ##############################################################################
  # Redshift Subnets
  ##############################################################################
  create_redshift_subnet_group                                   = var.create_redshift_subnet_group
  create_redshift_subnet_route_table                             = var.create_redshift_subnet_route_table
  enable_public_redshift                                         = var.enable_public_redshift
  redshift_acl_tags                                              = var.redshift_acl_tags
  redshift_dedicated_network_acl                                 = var.redshift_dedicated_network_acl
  redshift_inbound_acl_rules                                     = var.redshift_inbound_acl_rules
  redshift_outbound_acl_rules                                    = var.redshift_outbound_acl_rules
  redshift_route_table_tags                                      = var.redshift_route_table_tags
  redshift_subnet_assign_ipv6_address_on_creation                = var.redshift_subnet_assign_ipv6_address_on_creation
  redshift_subnet_enable_dns64                                   = var.redshift_subnet_enable_dns64
  redshift_subnet_enable_resource_name_dns_a_record_on_launch    = var.redshift_subnet_enable_resource_name_dns_a_record_on_launch
  redshift_subnet_enable_resource_name_dns_aaaa_record_on_launch = var.redshift_subnet_enable_resource_name_dns_aaaa_record_on_launch
  redshift_subnet_group_name                                     = var.redshift_subnet_group_name
  redshift_subnet_group_tags                                     = var.redshift_subnet_group_tags
  redshift_subnet_ipv6_native                                    = var.redshift_subnet_ipv6_native
  redshift_subnet_ipv6_prefixes                                  = var.redshift_subnet_ipv6_prefixes
  redshift_subnet_names                                          = var.redshift_subnet_names
  redshift_subnet_private_dns_hostname_type_on_launch            = var.redshift_subnet_private_dns_hostname_type_on_launch
  redshift_subnet_suffix                                         = var.redshift_subnet_suffix
  redshift_subnet_tags                                           = var.redshift_subnet_tags
  redshift_subnets                                               = var.redshift_subnets

  ##############################################################################
  # Outpost Subnets
  # EXAM: Outposts = AWS managed hardware in your on-premise data center
  ##############################################################################
  outpost_acl_tags                                              = var.outpost_acl_tags
  outpost_arn                                                   = var.outpost_arn
  outpost_az                                                    = var.outpost_az
  outpost_dedicated_network_acl                                 = var.outpost_dedicated_network_acl
  outpost_inbound_acl_rules                                     = var.outpost_inbound_acl_rules
  outpost_outbound_acl_rules                                    = var.outpost_outbound_acl_rules
  outpost_subnet_assign_ipv6_address_on_creation                = var.outpost_subnet_assign_ipv6_address_on_creation
  outpost_subnet_enable_dns64                                   = var.outpost_subnet_enable_dns64
  outpost_subnet_enable_resource_name_dns_a_record_on_launch    = var.outpost_subnet_enable_resource_name_dns_a_record_on_launch
  outpost_subnet_enable_resource_name_dns_aaaa_record_on_launch = var.outpost_subnet_enable_resource_name_dns_aaaa_record_on_launch
  outpost_subnet_ipv6_native                                    = var.outpost_subnet_ipv6_native
  outpost_subnet_ipv6_prefixes                                  = var.outpost_subnet_ipv6_prefixes
  outpost_subnet_names                                          = var.outpost_subnet_names
  outpost_subnet_private_dns_hostname_type_on_launch            = var.outpost_subnet_private_dns_hostname_type_on_launch
  outpost_subnet_suffix                                         = var.outpost_subnet_suffix
  outpost_subnet_tags                                           = var.outpost_subnet_tags
  outpost_subnets                                               = var.outpost_subnets

  ##############################################################################
  # Internet Gateway
  # EXAM: One IGW per VPC only
  # EXAM: IGW attaches to the VPC, not to individual subnets
  # EXAM: Public subnet = subnet whose route table has 0.0.0.0/0 → IGW
  ##############################################################################
  create_egress_only_igw = var.create_egress_only_igw
  create_igw             = var.create_igw
  igw_tags               = var.igw_tags

  ##############################################################################
  # NAT Gateway
  # EXAM: 3 scenarios —
  #   1. One per subnet (default)  enable_nat_gateway=true
  #   2. Single NAT GW (dev/stage) single_nat_gateway=true      ← locals auto-set
  #   3. One per AZ    (prod HA)   one_nat_gateway_per_az=true  ← locals auto-set
  # EXAM: NAT GW = AWS managed, highly available within AZ, no patching
  # EXAM: NAT Instance = EC2 you manage, cheaper, must disable src/dst check
  # EXAM: NAT GW cannot be used by resources in the same subnet
  ##############################################################################
  create_private_nat_gateway_route   = var.create_private_nat_gateway_route
  enable_nat_gateway                 = var.enable_nat_gateway
  external_nat_ip_ids                = var.external_nat_ip_ids
  external_nat_ips                   = var.external_nat_ips
  nat_eip_tags                       = var.nat_eip_tags
  nat_gateway_destination_cidr_block = var.nat_gateway_destination_cidr_block
  nat_gateway_tags                   = var.nat_gateway_tags
  one_nat_gateway_per_az             = local.one_nat_gateway_per_az
  reuse_nat_ips                      = var.reuse_nat_ips
  single_nat_gateway                 = local.single_nat_gateway

  ##############################################################################
  # Route Tables
  ##############################################################################
  create_multiple_intra_route_tables  = var.create_multiple_intra_route_tables
  create_multiple_public_route_tables = var.create_multiple_public_route_tables
  private_route_table_tags            = var.private_route_table_tags
  propagate_intra_route_tables_vgw    = var.propagate_intra_route_tables_vgw
  propagate_private_route_tables_vgw  = var.propagate_private_route_tables_vgw
  propagate_public_route_tables_vgw   = var.propagate_public_route_tables_vgw
  public_route_table_tags             = var.public_route_table_tags

  ##############################################################################
  # Default Route Table
  ##############################################################################
  default_route_table_name             = var.default_route_table_name
  default_route_table_propagating_vgws = var.default_route_table_propagating_vgws
  default_route_table_routes           = var.default_route_table_routes
  default_route_table_tags             = var.default_route_table_tags
  manage_default_route_table           = var.manage_default_route_table

  ##############################################################################
  # Network ACLs (NACLs)
  # EXAM: NACLs are STATELESS — must allow both inbound AND outbound explicitly
  # EXAM: NACLs process rules in NUMBER ORDER (lowest number first)
  # EXAM: NACLs apply at subnet level, SGs apply at instance level
  # EXAM: SGs are STATEFUL — return traffic is automatically allowed
  ##############################################################################
  default_network_acl_egress    = var.default_network_acl_egress
  default_network_acl_ingress   = var.default_network_acl_ingress
  default_network_acl_name      = var.default_network_acl_name
  default_network_acl_tags      = var.default_network_acl_tags
  manage_default_network_acl    = var.manage_default_network_acl
  private_acl_tags              = var.private_acl_tags
  private_dedicated_network_acl = var.private_dedicated_network_acl
  private_inbound_acl_rules     = var.private_inbound_acl_rules
  private_outbound_acl_rules    = var.private_outbound_acl_rules
  public_acl_tags               = var.public_acl_tags
  public_dedicated_network_acl  = var.public_dedicated_network_acl
  public_inbound_acl_rules      = var.public_inbound_acl_rules
  public_outbound_acl_rules     = var.public_outbound_acl_rules

  ##############################################################################
  # Default Security Group
  # EXAM: Best practice — lock down default SG to deny all (CIS benchmark)
  ##############################################################################
  default_security_group_egress  = var.default_security_group_egress
  default_security_group_ingress = var.default_security_group_ingress
  default_security_group_name    = var.default_security_group_name
  default_security_group_tags    = var.default_security_group_tags
  manage_default_security_group  = var.manage_default_security_group

  ##############################################################################
  # Default VPC
  ##############################################################################
  default_vpc_enable_dns_hostnames = var.default_vpc_enable_dns_hostnames
  default_vpc_enable_dns_support   = var.default_vpc_enable_dns_support
  default_vpc_name                 = var.default_vpc_name
  default_vpc_tags                 = var.default_vpc_tags
  manage_default_vpc               = var.manage_default_vpc

  ##############################################################################
  # VPN Gateway + Customer Gateway
  # EXAM: VPN Gateway (VGW) = AWS side of Site-to-Site VPN connection
  # EXAM: Customer Gateway (CGW) = your on-premise router/firewall
  # EXAM: Site-to-Site VPN uses IPSec, goes over public internet (encrypted)
  # EXAM: Direct Connect = dedicated private line, NOT over internet
  ##############################################################################
  amazon_side_asn       = var.amazon_side_asn
  customer_gateway_tags = var.customer_gateway_tags
  customer_gateways     = var.customer_gateways
  enable_vpn_gateway    = var.enable_vpn_gateway
  vpn_gateway_az        = var.vpn_gateway_az
  vpn_gateway_id        = var.vpn_gateway_id
  vpn_gateway_tags      = var.vpn_gateway_tags

  ##############################################################################
  # DHCP Options
  ##############################################################################
  dhcp_options_domain_name                       = var.dhcp_options_domain_name
  dhcp_options_domain_name_servers               = var.dhcp_options_domain_name_servers
  dhcp_options_ipv6_address_preferred_lease_time = var.dhcp_options_ipv6_address_preferred_lease_time
  dhcp_options_netbios_name_servers              = var.dhcp_options_netbios_name_servers
  dhcp_options_netbios_node_type                 = var.dhcp_options_netbios_node_type
  dhcp_options_ntp_servers                       = var.dhcp_options_ntp_servers
  dhcp_options_tags                              = var.dhcp_options_tags
  enable_dhcp_options                            = var.enable_dhcp_options

  ##############################################################################
  # VPC Flow Logs
  # EXAM: Flow logs capture → src IP, dst IP, port, protocol, bytes, action
  # EXAM: Flow logs do NOT capture → packet content, DNS query names
  # EXAM: Destinations → S3 bucket, CloudWatch Logs, Kinesis Data Firehose
  # EXAM: Traffic types → ACCEPT, REJECT, ALL
  # Auto-enabled in prod via locals.tf
  ##############################################################################
  create_flow_log_cloudwatch_iam_role             = local.create_flow_log_cloudwatch_iam_role
  create_flow_log_cloudwatch_log_group            = local.create_flow_log_cloudwatch_log_group
  enable_flow_log                                 = local.enable_flow_log
  flow_log_cloudwatch_iam_role_arn                = var.flow_log_cloudwatch_iam_role_arn
  flow_log_cloudwatch_iam_role_conditions         = var.flow_log_cloudwatch_iam_role_conditions
  flow_log_cloudwatch_log_group_class             = var.flow_log_cloudwatch_log_group_class
  flow_log_cloudwatch_log_group_kms_key_id        = var.flow_log_cloudwatch_log_group_kms_key_id
  flow_log_cloudwatch_log_group_name_prefix       = var.flow_log_cloudwatch_log_group_name_prefix
  flow_log_cloudwatch_log_group_name_suffix       = var.flow_log_cloudwatch_log_group_name_suffix
  flow_log_cloudwatch_log_group_retention_in_days = var.flow_log_cloudwatch_log_group_retention_in_days
  flow_log_cloudwatch_log_group_skip_destroy      = var.flow_log_cloudwatch_log_group_skip_destroy
  flow_log_deliver_cross_account_role             = var.flow_log_deliver_cross_account_role
  flow_log_destination_arn                        = var.flow_log_destination_arn
  flow_log_destination_type                       = var.flow_log_destination_type
  flow_log_file_format                            = var.flow_log_file_format
  flow_log_hive_compatible_partitions             = var.flow_log_hive_compatible_partitions
  flow_log_log_format                             = var.flow_log_log_format
  flow_log_max_aggregation_interval               = var.flow_log_max_aggregation_interval
  flow_log_per_hour_partition                     = var.flow_log_per_hour_partition
  flow_log_traffic_type                           = var.flow_log_traffic_type
  vpc_flow_log_iam_policy_name                    = var.vpc_flow_log_iam_policy_name
  vpc_flow_log_iam_policy_use_name_prefix         = var.vpc_flow_log_iam_policy_use_name_prefix
  vpc_flow_log_iam_role_name                      = var.vpc_flow_log_iam_role_name
  vpc_flow_log_iam_role_path                      = var.vpc_flow_log_iam_role_path
  vpc_flow_log_iam_role_use_name_prefix           = var.vpc_flow_log_iam_role_use_name_prefix
  vpc_flow_log_permissions_boundary               = var.vpc_flow_log_permissions_boundary
  vpc_flow_log_tags                               = var.vpc_flow_log_tags

  ##############################################################################
  # VPC Block Public Access
  # EXAM: Account-level control to block all public access across all VPCs
  ##############################################################################
  vpc_block_public_access_exclusions = var.vpc_block_public_access_exclusions
  vpc_block_public_access_options    = var.vpc_block_public_access_options

  ##############################################################################
  # IPAM (IP Address Manager)
  # EXAM: IPAM = centrally plan, track, and monitor IP addresses across AWS
  ##############################################################################
  ipv4_ipam_pool_id                    = var.ipv4_ipam_pool_id
  ipv4_netmask_length                  = var.ipv4_netmask_length
  ipv6_cidr                            = var.ipv6_cidr
  ipv6_cidr_block_network_border_group = var.ipv6_cidr_block_network_border_group
  ipv6_ipam_pool_id                    = var.ipv6_ipam_pool_id
  ipv6_netmask_length                  = var.ipv6_netmask_length
  use_ipam_pool                        = var.use_ipam_pool

  ##############################################################################
  # Customer Owned IP (Outpost specific)
  ##############################################################################
  customer_owned_ipv4_pool        = var.customer_owned_ipv4_pool
  map_customer_owned_ip_on_launch = var.map_customer_owned_ip_on_launch
}

