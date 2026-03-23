################################################################################
# General
################################################################################

variable "create" {
  description = "Controls whether VPC and all resources will be created"
  type        = bool
  default     = true
}

variable "region" {
  description = "AWS region where VPC will be created"
  type        = string
  # default     = "ap-south-1"
}

variable "environment" {
  description = "Deployment environment. Controls NAT GW and flow log behavior."
  type        = string
  default     = "dev"

  validation {
    condition     = contains(["dev", "stage", "prod"], var.environment)
    error_message = "Environment must be one of: dev, stage, prod."
  }
}

variable "name" {
  description = "Name of the VPC. Auto-generated as rohanmatre-{env}-{region}-vpc if null."
  type        = string
  default     = null
}

variable "tags" {
  description = "Additional tags merged with common tags"
  type        = map(string)
  default     = {}
}

variable "vpc_tags" {
  description = "Additional tags for the VPC only"
  type        = map(string)
  default     = {}
}

################################################################################
# VPC Core
################################################################################

variable "cidr" {
  description = "IPv4 CIDR block for the VPC"
  type        = string
  default     = "10.0.0.0/16"

  validation {
    condition     = can(cidrnetmask(var.cidr))
    error_message = "Must be a valid IPv4 CIDR block e.g. 10.0.0.0/16"
  }
}

variable "secondary_cidr_blocks" {
  description = "List of secondary CIDR blocks to associate with the VPC"
  type        = list(string)
  default     = []
}

variable "instance_tenancy" {
  description = "Tenancy option for instances: default or dedicated"
  type        = string
  default     = "default"
}

variable "enable_dns_hostnames" {
  description = "Enable DNS hostnames in the VPC. Required for RDS, EKS, Route53 private zones."
  type        = bool
  default     = true
}

variable "enable_dns_support" {
  description = "Enable DNS support in the VPC"
  type        = bool
  default     = true
}

variable "enable_ipv6" {
  description = "Request Amazon-provided IPv6 CIDR block (/56) for the VPC"
  type        = bool
  default     = false
}

variable "enable_network_address_usage_metrics" {
  description = "Enable network address usage metrics for the VPC"
  type        = bool
  default     = null
}

################################################################################
# Availability Zones
################################################################################

variable "azs" {
  description = "List of availability zones. Auto-derived from region if empty."
  type        = list(string)
  default     = []
}

################################################################################
# Public Subnets
################################################################################

variable "public_subnets" {
  description = "List of CIDR blocks for public subnets"
  type        = list(string)
  default     = ["10.0.1.0/24", "10.0.2.0/24"]
}

variable "public_subnet_names" {
  description = "Explicit names for public subnets. Auto-generated if empty."
  type        = list(string)
  default     = []
}

variable "public_subnet_suffix" {
  description = "Suffix appended to public subnet names"
  type        = string
  default     = "public"
}

variable "map_public_ip_on_launch" {
  description = "Auto-assign public IP to instances launched in public subnets"
  type        = bool
  default     = false
}

variable "public_subnet_tags" {
  description = "Additional tags for public subnets"
  type        = map(string)
  default     = {}
}

variable "public_subnet_tags_per_az" {
  description = "Additional tags for public subnets keyed by AZ"
  type        = map(map(string))
  default     = {}
}

variable "public_subnet_assign_ipv6_address_on_creation" {
  description = "Assign IPv6 address to interfaces in public subnets on creation"
  type        = bool
  default     = false
}

variable "public_subnet_enable_dns64" {
  description = "Enable DNS64 in public subnets"
  type        = bool
  default     = true
}

variable "public_subnet_enable_resource_name_dns_a_record_on_launch" {
  description = "Respond to DNS queries for instance hostnames with A records in public subnets"
  type        = bool
  default     = false
}

variable "public_subnet_enable_resource_name_dns_aaaa_record_on_launch" {
  description = "Respond to DNS queries for instance hostnames with AAAA records in public subnets"
  type        = bool
  default     = true
}

variable "public_subnet_ipv6_native" {
  description = "Create IPv6-only public subnets"
  type        = bool
  default     = false
}

variable "public_subnet_ipv6_prefixes" {
  description = "IPv6 prefixes for public subnets based on /56 prefix"
  type        = list(string)
  default     = []
}

variable "public_subnet_private_dns_hostname_type_on_launch" {
  description = "Hostname type for instances in public subnets: ip-name or resource-name"
  type        = string
  default     = null
}

variable "public_route_table_tags" {
  description = "Additional tags for public route tables"
  type        = map(string)
  default     = {}
}

variable "create_multiple_public_route_tables" {
  description = "Create a separate route table for each public subnet"
  type        = bool
  default     = false
}

variable "propagate_public_route_tables_vgw" {
  description = "Enable VGW route propagation for public route tables"
  type        = bool
  default     = false
}

################################################################################
# Private Subnets
################################################################################

variable "private_subnets" {
  description = "List of CIDR blocks for private subnets"
  type        = list(string)
  default     = ["10.0.11.0/24", "10.0.12.0/24"]
}

variable "private_subnet_names" {
  description = "Explicit names for private subnets. Auto-generated if empty."
  type        = list(string)
  default     = []
}

variable "private_subnet_suffix" {
  description = "Suffix appended to private subnet names"
  type        = string
  default     = "private"
}

variable "private_subnet_tags" {
  description = "Additional tags for private subnets"
  type        = map(string)
  default     = {}
}

variable "private_subnet_tags_per_az" {
  description = "Additional tags for private subnets keyed by AZ"
  type        = map(map(string))
  default     = {}
}

variable "private_subnet_assign_ipv6_address_on_creation" {
  description = "Assign IPv6 address to interfaces in private subnets on creation"
  type        = bool
  default     = false
}

variable "private_subnet_enable_dns64" {
  description = "Enable DNS64 in private subnets"
  type        = bool
  default     = true
}

variable "private_subnet_enable_resource_name_dns_a_record_on_launch" {
  description = "Respond to DNS queries for instance hostnames with A records in private subnets"
  type        = bool
  default     = false
}

variable "private_subnet_enable_resource_name_dns_aaaa_record_on_launch" {
  description = "Respond to DNS queries for instance hostnames with AAAA records in private subnets"
  type        = bool
  default     = true
}

variable "private_subnet_ipv6_native" {
  description = "Create IPv6-only private subnets"
  type        = bool
  default     = false
}

variable "private_subnet_ipv6_prefixes" {
  description = "IPv6 prefixes for private subnets based on /56 prefix"
  type        = list(string)
  default     = []
}

variable "private_subnet_private_dns_hostname_type_on_launch" {
  description = "Hostname type for instances in private subnets: ip-name or resource-name"
  type        = string
  default     = null
}

variable "private_route_table_tags" {
  description = "Additional tags for private route tables"
  type        = map(string)
  default     = {}
}

variable "propagate_private_route_tables_vgw" {
  description = "Enable VGW route propagation for private route tables"
  type        = bool
  default     = false
}

################################################################################
# Database Subnets
################################################################################

variable "database_subnets" {
  description = "List of CIDR blocks for database subnets"
  type        = list(string)
  default     = []
}

variable "database_subnet_names" {
  description = "Explicit names for database subnets. Auto-generated if empty."
  type        = list(string)
  default     = []
}

variable "database_subnet_suffix" {
  description = "Suffix appended to database subnet names"
  type        = string
  default     = "db"
}

variable "database_subnet_tags" {
  description = "Additional tags for database subnets"
  type        = map(string)
  default     = {}
}

variable "database_subnet_group_name" {
  description = "Name of the RDS database subnet group"
  type        = string
  default     = null
}

variable "database_subnet_group_tags" {
  description = "Additional tags for the database subnet group"
  type        = map(string)
  default     = {}
}

variable "create_database_subnet_group" {
  description = "Create RDS subnet group. Auto-disabled if database_subnets is empty."
  type        = bool
  default     = true
}

variable "create_database_subnet_route_table" {
  description = "Create a dedicated route table for database subnets"
  type        = bool
  default     = false
}

variable "create_database_internet_gateway_route" {
  description = "Create IGW route for public database access (not recommended for prod)"
  type        = bool
  default     = false
}

variable "create_database_nat_gateway_route" {
  description = "Create NAT GW route for database subnets internet access"
  type        = bool
  default     = false
}

variable "database_route_table_tags" {
  description = "Additional tags for database route tables"
  type        = map(string)
  default     = {}
}

variable "database_subnet_assign_ipv6_address_on_creation" {
  description = "Assign IPv6 address to interfaces in database subnets on creation"
  type        = bool
  default     = false
}

variable "database_subnet_enable_dns64" {
  description = "Enable DNS64 in database subnets"
  type        = bool
  default     = true
}

variable "database_subnet_enable_resource_name_dns_a_record_on_launch" {
  description = "Respond to DNS queries for instance hostnames with A records in database subnets"
  type        = bool
  default     = false
}

variable "database_subnet_enable_resource_name_dns_aaaa_record_on_launch" {
  description = "Respond to DNS queries for instance hostnames with AAAA records in database subnets"
  type        = bool
  default     = true
}

variable "database_subnet_ipv6_native" {
  description = "Create IPv6-only database subnets"
  type        = bool
  default     = false
}

variable "database_subnet_ipv6_prefixes" {
  description = "IPv6 prefixes for database subnets based on /56 prefix"
  type        = list(string)
  default     = []
}

variable "database_subnet_private_dns_hostname_type_on_launch" {
  description = "Hostname type for instances in database subnets: ip-name or resource-name"
  type        = string
  default     = null
}

variable "database_acl_tags" {
  description = "Additional tags for the database subnets network ACL"
  type        = map(string)
  default     = {}
}

variable "database_dedicated_network_acl" {
  description = "Use dedicated NACL with custom rules for database subnets"
  type        = bool
  default     = false
}

variable "database_inbound_acl_rules" {
  description = "Database subnets inbound network ACL rules"
  type        = list(map(string))
  default = [
    {
      rule_number = 100
      rule_action = "allow"
      from_port   = 0
      to_port     = 0
      protocol    = "-1"
      cidr_block  = "0.0.0.0/0"
    }
  ]
}

variable "database_outbound_acl_rules" {
  description = "Database subnets outbound network ACL rules"
  type        = list(map(string))
  default = [
    {
      rule_number = 100
      rule_action = "allow"
      from_port   = 0
      to_port     = 0
      protocol    = "-1"
      cidr_block  = "0.0.0.0/0"
    }
  ]
}

################################################################################
# Intra Subnets
################################################################################

variable "intra_subnets" {
  description = "List of CIDR blocks for intra subnets (no internet access)"
  type        = list(string)
  default     = []
}

variable "intra_subnet_names" {
  description = "Explicit names for intra subnets. Auto-generated if empty."
  type        = list(string)
  default     = []
}

variable "intra_subnet_suffix" {
  description = "Suffix appended to intra subnet names"
  type        = string
  default     = "intra"
}

variable "intra_subnet_tags" {
  description = "Additional tags for intra subnets"
  type        = map(string)
  default     = {}
}

variable "intra_route_table_tags" {
  description = "Additional tags for intra route tables"
  type        = map(string)
  default     = {}
}

variable "create_multiple_intra_route_tables" {
  description = "Create a separate route table for each intra subnet"
  type        = bool
  default     = false
}

variable "propagate_intra_route_tables_vgw" {
  description = "Enable VGW route propagation for intra route tables"
  type        = bool
  default     = false
}

variable "intra_subnet_assign_ipv6_address_on_creation" {
  description = "Assign IPv6 address to interfaces in intra subnets on creation"
  type        = bool
  default     = false
}

variable "intra_subnet_enable_dns64" {
  description = "Enable DNS64 in intra subnets"
  type        = bool
  default     = true
}

variable "intra_subnet_enable_resource_name_dns_a_record_on_launch" {
  description = "Respond to DNS queries for instance hostnames with A records in intra subnets"
  type        = bool
  default     = false
}

variable "intra_subnet_enable_resource_name_dns_aaaa_record_on_launch" {
  description = "Respond to DNS queries for instance hostnames with AAAA records in intra subnets"
  type        = bool
  default     = true
}

variable "intra_subnet_ipv6_native" {
  description = "Create IPv6-only intra subnets"
  type        = bool
  default     = false
}

variable "intra_subnet_ipv6_prefixes" {
  description = "IPv6 prefixes for intra subnets based on /56 prefix"
  type        = list(string)
  default     = []
}

variable "intra_subnet_private_dns_hostname_type_on_launch" {
  description = "Hostname type for instances in intra subnets"
  type        = string
  default     = null
}

variable "intra_acl_tags" {
  description = "Additional tags for intra subnets network ACL"
  type        = map(string)
  default     = {}
}

variable "intra_dedicated_network_acl" {
  description = "Use dedicated NACL with custom rules for intra subnets"
  type        = bool
  default     = false
}

variable "intra_inbound_acl_rules" {
  description = "Intra subnets inbound network ACL rules"
  type        = list(map(string))
  default = [
    {
      rule_number = 100
      rule_action = "allow"
      from_port   = 0
      to_port     = 0
      protocol    = "-1"
      cidr_block  = "0.0.0.0/0"
    }
  ]
}

variable "intra_outbound_acl_rules" {
  description = "Intra subnets outbound network ACL rules"
  type        = list(map(string))
  default = [
    {
      rule_number = 100
      rule_action = "allow"
      from_port   = 0
      to_port     = 0
      protocol    = "-1"
      cidr_block  = "0.0.0.0/0"
    }
  ]
}

################################################################################
# ElastiCache Subnets
################################################################################

variable "elasticache_subnets" {
  description = "List of CIDR blocks for ElastiCache subnets"
  type        = list(string)
  default     = []
}

variable "elasticache_subnet_names" {
  description = "Explicit names for ElastiCache subnets"
  type        = list(string)
  default     = []
}

variable "elasticache_subnet_suffix" {
  description = "Suffix appended to ElastiCache subnet names"
  type        = string
  default     = "elasticache"
}

variable "elasticache_subnet_tags" {
  description = "Additional tags for ElastiCache subnets"
  type        = map(string)
  default     = {}
}

variable "elasticache_subnet_group_name" {
  description = "Name of the ElastiCache subnet group"
  type        = string
  default     = null
}

variable "elasticache_subnet_group_tags" {
  description = "Additional tags for the ElastiCache subnet group"
  type        = map(string)
  default     = {}
}

variable "create_elasticache_subnet_group" {
  description = "Create ElastiCache subnet group"
  type        = bool
  default     = true
}

variable "create_elasticache_subnet_route_table" {
  description = "Create a separate route table for ElastiCache subnets"
  type        = bool
  default     = false
}

variable "elasticache_route_table_tags" {
  description = "Additional tags for ElastiCache route tables"
  type        = map(string)
  default     = {}
}

variable "elasticache_subnet_assign_ipv6_address_on_creation" {
  description = "Assign IPv6 address to interfaces in ElastiCache subnets on creation"
  type        = bool
  default     = false
}

variable "elasticache_subnet_enable_dns64" {
  description = "Enable DNS64 in ElastiCache subnets"
  type        = bool
  default     = true
}

variable "elasticache_subnet_enable_resource_name_dns_a_record_on_launch" {
  description = "Respond to DNS queries with A records in ElastiCache subnets"
  type        = bool
  default     = false
}

variable "elasticache_subnet_enable_resource_name_dns_aaaa_record_on_launch" {
  description = "Respond to DNS queries with AAAA records in ElastiCache subnets"
  type        = bool
  default     = true
}

variable "elasticache_subnet_ipv6_native" {
  description = "Create IPv6-only ElastiCache subnets"
  type        = bool
  default     = false
}

variable "elasticache_subnet_ipv6_prefixes" {
  description = "IPv6 prefixes for ElastiCache subnets"
  type        = list(string)
  default     = []
}

variable "elasticache_subnet_private_dns_hostname_type_on_launch" {
  description = "Hostname type for instances in ElastiCache subnets"
  type        = string
  default     = null
}

variable "elasticache_acl_tags" {
  description = "Additional tags for ElastiCache subnets network ACL"
  type        = map(string)
  default     = {}
}

variable "elasticache_dedicated_network_acl" {
  description = "Use dedicated NACL for ElastiCache subnets"
  type        = bool
  default     = false
}

variable "elasticache_inbound_acl_rules" {
  description = "ElastiCache subnets inbound network ACL rules"
  type        = list(map(string))
  default = [
    {
      rule_number = 100
      rule_action = "allow"
      from_port   = 0
      to_port     = 0
      protocol    = "-1"
      cidr_block  = "0.0.0.0/0"
    }
  ]
}

variable "elasticache_outbound_acl_rules" {
  description = "ElastiCache subnets outbound network ACL rules"
  type        = list(map(string))
  default = [
    {
      rule_number = 100
      rule_action = "allow"
      from_port   = 0
      to_port     = 0
      protocol    = "-1"
      cidr_block  = "0.0.0.0/0"
    }
  ]
}

################################################################################
# Redshift Subnets
################################################################################

variable "redshift_subnets" {
  description = "List of CIDR blocks for Redshift subnets"
  type        = list(string)
  default     = []
}

variable "redshift_subnet_names" {
  description = "Explicit names for Redshift subnets"
  type        = list(string)
  default     = []
}

variable "redshift_subnet_suffix" {
  description = "Suffix appended to Redshift subnet names"
  type        = string
  default     = "redshift"
}

variable "redshift_subnet_tags" {
  description = "Additional tags for Redshift subnets"
  type        = map(string)
  default     = {}
}

variable "redshift_subnet_group_name" {
  description = "Name of the Redshift subnet group"
  type        = string
  default     = null
}

variable "redshift_subnet_group_tags" {
  description = "Additional tags for the Redshift subnet group"
  type        = map(string)
  default     = {}
}

variable "create_redshift_subnet_group" {
  description = "Create Redshift subnet group"
  type        = bool
  default     = true
}

variable "create_redshift_subnet_route_table" {
  description = "Create a separate route table for Redshift subnets"
  type        = bool
  default     = false
}

variable "enable_public_redshift" {
  description = "Associate Redshift subnets with public route table"
  type        = bool
  default     = false
}

variable "redshift_route_table_tags" {
  description = "Additional tags for Redshift route tables"
  type        = map(string)
  default     = {}
}

variable "redshift_subnet_assign_ipv6_address_on_creation" {
  description = "Assign IPv6 address to interfaces in Redshift subnets on creation"
  type        = bool
  default     = false
}

variable "redshift_subnet_enable_dns64" {
  description = "Enable DNS64 in Redshift subnets"
  type        = bool
  default     = true
}

variable "redshift_subnet_enable_resource_name_dns_a_record_on_launch" {
  description = "Respond to DNS queries with A records in Redshift subnets"
  type        = bool
  default     = false
}

variable "redshift_subnet_enable_resource_name_dns_aaaa_record_on_launch" {
  description = "Respond to DNS queries with AAAA records in Redshift subnets"
  type        = bool
  default     = true
}

variable "redshift_subnet_ipv6_native" {
  description = "Create IPv6-only Redshift subnets"
  type        = bool
  default     = false
}

variable "redshift_subnet_ipv6_prefixes" {
  description = "IPv6 prefixes for Redshift subnets"
  type        = list(string)
  default     = []
}

variable "redshift_subnet_private_dns_hostname_type_on_launch" {
  description = "Hostname type for instances in Redshift subnets"
  type        = string
  default     = null
}

variable "redshift_acl_tags" {
  description = "Additional tags for Redshift subnets network ACL"
  type        = map(string)
  default     = {}
}

variable "redshift_dedicated_network_acl" {
  description = "Use dedicated NACL for Redshift subnets"
  type        = bool
  default     = false
}

variable "redshift_inbound_acl_rules" {
  description = "Redshift subnets inbound network ACL rules"
  type        = list(map(string))
  default = [
    {
      rule_number = 100
      rule_action = "allow"
      from_port   = 0
      to_port     = 0
      protocol    = "-1"
      cidr_block  = "0.0.0.0/0"
    }
  ]
}

variable "redshift_outbound_acl_rules" {
  description = "Redshift subnets outbound network ACL rules"
  type        = list(map(string))
  default = [
    {
      rule_number = 100
      rule_action = "allow"
      from_port   = 0
      to_port     = 0
      protocol    = "-1"
      cidr_block  = "0.0.0.0/0"
    }
  ]
}

################################################################################
# Outpost Subnets
################################################################################

variable "outpost_arn" {
  description = "ARN of the Outpost to create subnets in"
  type        = string
  default     = null
}

variable "outpost_az" {
  description = "AZ where the Outpost is anchored"
  type        = string
  default     = null
}

variable "outpost_subnets" {
  description = "List of CIDR blocks for Outpost subnets"
  type        = list(string)
  default     = []
}

variable "outpost_subnet_names" {
  description = "Explicit names for Outpost subnets"
  type        = list(string)
  default     = []
}

variable "outpost_subnet_suffix" {
  description = "Suffix appended to Outpost subnet names"
  type        = string
  default     = "outpost"
}

variable "outpost_subnet_tags" {
  description = "Additional tags for Outpost subnets"
  type        = map(string)
  default     = {}
}

variable "outpost_subnet_assign_ipv6_address_on_creation" {
  description = "Assign IPv6 address to interfaces in Outpost subnets on creation"
  type        = bool
  default     = false
}

variable "outpost_subnet_enable_dns64" {
  description = "Enable DNS64 in Outpost subnets"
  type        = bool
  default     = true
}

variable "outpost_subnet_enable_resource_name_dns_a_record_on_launch" {
  description = "Respond to DNS queries with A records in Outpost subnets"
  type        = bool
  default     = false
}

variable "outpost_subnet_enable_resource_name_dns_aaaa_record_on_launch" {
  description = "Respond to DNS queries with AAAA records in Outpost subnets"
  type        = bool
  default     = true
}

variable "outpost_subnet_ipv6_native" {
  description = "Create IPv6-only Outpost subnets"
  type        = bool
  default     = false
}

variable "outpost_subnet_ipv6_prefixes" {
  description = "IPv6 prefixes for Outpost subnets"
  type        = list(string)
  default     = []
}

variable "outpost_subnet_private_dns_hostname_type_on_launch" {
  description = "Hostname type for instances in Outpost subnets"
  type        = string
  default     = null
}

variable "outpost_acl_tags" {
  description = "Additional tags for Outpost subnets network ACL"
  type        = map(string)
  default     = {}
}

variable "outpost_dedicated_network_acl" {
  description = "Use dedicated NACL for Outpost subnets"
  type        = bool
  default     = false
}

variable "outpost_inbound_acl_rules" {
  description = "Outpost subnets inbound network ACL rules"
  type        = list(map(string))
  default = [
    {
      rule_number = 100
      rule_action = "allow"
      from_port   = 0
      to_port     = 0
      protocol    = "-1"
      cidr_block  = "0.0.0.0/0"
    }
  ]
}

variable "outpost_outbound_acl_rules" {
  description = "Outpost subnets outbound network ACL rules"
  type        = list(map(string))
  default = [
    {
      rule_number = 100
      rule_action = "allow"
      from_port   = 0
      to_port     = 0
      protocol    = "-1"
      cidr_block  = "0.0.0.0/0"
    }
  ]
}

################################################################################
# Internet Gateway
################################################################################

variable "create_igw" {
  description = "Create Internet Gateway for public subnets"
  type        = bool
  default     = true
}

variable "create_egress_only_igw" {
  description = "Create an Egress Only Internet Gateway for IPv6 traffic"
  type        = bool
  default     = true
}

variable "igw_tags" {
  description = "Additional tags for the Internet Gateway"
  type        = map(string)
  default     = {}
}

################################################################################
# NAT Gateway
################################################################################

variable "enable_nat_gateway" {
  description = "Provision NAT Gateways for private subnet internet access"
  type        = bool
  default     = true
}

variable "single_nat_gateway" {
  description = "Use single shared NAT GW. Overridden by locals for dev/prod."
  type        = bool
  default     = false
}

variable "one_nat_gateway_per_az" {
  description = "One NAT GW per AZ for HA. Overridden by locals for dev/prod."
  type        = bool
  default     = false
}

variable "reuse_nat_ips" {
  description = "Reuse existing EIPs for NAT Gateways"
  type        = bool
  default     = false
}

variable "external_nat_ip_ids" {
  description = "List of existing EIP IDs to assign to NAT Gateways"
  type        = list(string)
  default     = []
}

variable "external_nat_ips" {
  description = "List of EIPs for nat_public_ips output"
  type        = list(string)
  default     = []
}

variable "nat_eip_tags" {
  description = "Additional tags for NAT EIPs"
  type        = map(string)
  default     = {}
}

variable "nat_gateway_tags" {
  description = "Additional tags for NAT Gateways"
  type        = map(string)
  default     = {}
}

variable "nat_gateway_destination_cidr_block" {
  description = "Custom destination CIDR for private NAT Gateway route"
  type        = string
  default     = "0.0.0.0/0"
}

variable "create_private_nat_gateway_route" {
  description = "Create NAT gateway route for private subnets"
  type        = bool
  default     = true
}

################################################################################
# Default Route Table
################################################################################

variable "manage_default_route_table" {
  description = "Manage the default route table"
  type        = bool
  default     = true
}

variable "default_route_table_name" {
  description = "Name for the default route table"
  type        = string
  default     = null
}

variable "default_route_table_propagating_vgws" {
  description = "List of VGWs for default route table propagation"
  type        = list(string)
  default     = []
}

variable "default_route_table_routes" {
  description = "Configuration block of routes for default route table"
  type        = list(map(string))
  default     = []
}

variable "default_route_table_tags" {
  description = "Additional tags for the default route table"
  type        = map(string)
  default     = {}
}

################################################################################
# Network ACLs
################################################################################

variable "manage_default_network_acl" {
  description = "Adopt and manage the Default Network ACL"
  type        = bool
  default     = true
}

variable "default_network_acl_name" {
  description = "Name for the Default Network ACL"
  type        = string
  default     = null
}

variable "default_network_acl_tags" {
  description = "Additional tags for the Default Network ACL"
  type        = map(string)
  default     = {}
}

variable "default_network_acl_ingress" {
  description = "Ingress rules for the Default Network ACL"
  type        = list(map(string))
  default = [
    {
      rule_no    = 100
      action     = "allow"
      from_port  = 0
      to_port    = 0
      protocol   = "-1"
      cidr_block = "0.0.0.0/0"
    },
    {
      rule_no         = 101
      action          = "allow"
      from_port       = 0
      to_port         = 0
      protocol        = "-1"
      ipv6_cidr_block = "::/0"
    }
  ]
}

variable "default_network_acl_egress" {
  description = "Egress rules for the Default Network ACL"
  type        = list(map(string))
  default = [
    {
      rule_no    = 100
      action     = "allow"
      from_port  = 0
      to_port    = 0
      protocol   = "-1"
      cidr_block = "0.0.0.0/0"
    },
    {
      rule_no         = 101
      action          = "allow"
      from_port       = 0
      to_port         = 0
      protocol        = "-1"
      ipv6_cidr_block = "::/0"
    }
  ]
}

variable "public_dedicated_network_acl" {
  description = "Use dedicated NACL with custom rules for public subnets"
  type        = bool
  default     = false
}

variable "public_inbound_acl_rules" {
  description = "Public subnets inbound network ACL rules"
  type        = list(map(string))
  default = [
    {
      rule_number = 100
      rule_action = "allow"
      from_port   = 0
      to_port     = 0
      protocol    = "-1"
      cidr_block  = "0.0.0.0/0"
    }
  ]
}

variable "public_outbound_acl_rules" {
  description = "Public subnets outbound network ACL rules"
  type        = list(map(string))
  default = [
    {
      rule_number = 100
      rule_action = "allow"
      from_port   = 0
      to_port     = 0
      protocol    = "-1"
      cidr_block  = "0.0.0.0/0"
    }
  ]
}

variable "public_acl_tags" {
  description = "Additional tags for public subnets network ACL"
  type        = map(string)
  default     = {}
}

variable "private_dedicated_network_acl" {
  description = "Use dedicated NACL with custom rules for private subnets"
  type        = bool
  default     = false
}

variable "private_inbound_acl_rules" {
  description = "Private subnets inbound network ACL rules"
  type        = list(map(string))
  default = [
    {
      rule_number = 100
      rule_action = "allow"
      from_port   = 0
      to_port     = 0
      protocol    = "-1"
      cidr_block  = "0.0.0.0/0"
    }
  ]
}

variable "private_outbound_acl_rules" {
  description = "Private subnets outbound network ACL rules"
  type        = list(map(string))
  default = [
    {
      rule_number = 100
      rule_action = "allow"
      from_port   = 0
      to_port     = 0
      protocol    = "-1"
      cidr_block  = "0.0.0.0/0"
    }
  ]
}

variable "private_acl_tags" {
  description = "Additional tags for private subnets network ACL"
  type        = map(string)
  default     = {}
}

################################################################################
# Default Security Group
################################################################################

variable "manage_default_security_group" {
  description = "Adopt and manage the default security group"
  type        = bool
  default     = true
}

variable "default_security_group_name" {
  description = "Name for the default security group"
  type        = string
  default     = null
}

variable "default_security_group_tags" {
  description = "Additional tags for the default security group"
  type        = map(string)
  default     = {}
}

variable "default_security_group_ingress" {
  description = "Ingress rules for the default security group"
  type        = list(map(string))
  default     = []
}

variable "default_security_group_egress" {
  description = "Egress rules for the default security group"
  type        = list(map(string))
  default     = []
}

################################################################################
# Default VPC
################################################################################

variable "manage_default_vpc" {
  description = "Adopt and manage the Default VPC"
  type        = bool
  default     = false
}

variable "default_vpc_name" {
  description = "Name for the Default VPC"
  type        = string
  default     = null
}

variable "default_vpc_tags" {
  description = "Additional tags for the Default VPC"
  type        = map(string)
  default     = {}
}

variable "default_vpc_enable_dns_hostnames" {
  description = "Enable DNS hostnames in the Default VPC"
  type        = bool
  default     = true
}

variable "default_vpc_enable_dns_support" {
  description = "Enable DNS support in the Default VPC"
  type        = bool
  default     = true
}

################################################################################
# VPN Gateway
################################################################################

variable "enable_vpn_gateway" {
  description = "Create a VPN Gateway and attach it to the VPC"
  type        = bool
  default     = false
}

variable "vpn_gateway_id" {
  description = "ID of an existing VPN Gateway to attach"
  type        = string
  default     = ""
}

variable "vpn_gateway_az" {
  description = "Availability Zone for the VPN Gateway"
  type        = string
  default     = null
}

variable "vpn_gateway_tags" {
  description = "Additional tags for the VPN Gateway"
  type        = map(string)
  default     = {}
}

variable "amazon_side_asn" {
  description = "ASN for the Amazon side of the VPN gateway"
  type        = string
  default     = "64512"
}

variable "customer_gateways" {
  description = "Map of Customer Gateway attributes (BGP ASN and external IP)"
  type        = map(map(any))
  default     = {}
}

variable "customer_gateway_tags" {
  description = "Additional tags for Customer Gateways"
  type        = map(string)
  default     = {}
}

################################################################################
# DHCP Options
################################################################################

variable "enable_dhcp_options" {
  description = "Create and use custom DHCP options set"
  type        = bool
  default     = false
}

variable "dhcp_options_domain_name" {
  description = "DNS domain name for DHCP options set"
  type        = string
  default     = ""
}

variable "dhcp_options_domain_name_servers" {
  description = "DNS server addresses for DHCP options set"
  type        = list(string)
  default     = ["AmazonProvidedDNS"]
}

variable "dhcp_options_ntp_servers" {
  description = "NTP server addresses for DHCP options set"
  type        = list(string)
  default     = []
}

variable "dhcp_options_netbios_name_servers" {
  description = "NetBIOS name server addresses for DHCP options set"
  type        = list(string)
  default     = []
}

variable "dhcp_options_netbios_node_type" {
  description = "NetBIOS node type for DHCP options set"
  type        = string
  default     = ""
}

variable "dhcp_options_ipv6_address_preferred_lease_time" {
  description = "IPv6 DHCPv6 lease renewal time in seconds"
  type        = number
  default     = null
}

variable "dhcp_options_tags" {
  description = "Additional tags for the DHCP options set"
  type        = map(string)
  default     = {}
}

################################################################################
# VPC Flow Logs
################################################################################

variable "enable_flow_log" {
  description = "Enable VPC Flow Logs. Auto-enabled in prod via locals."
  type        = bool
  default     = false
}

variable "create_flow_log_cloudwatch_log_group" {
  description = "Create CloudWatch log group for flow logs. Auto-enabled in prod."
  type        = bool
  default     = false
}

variable "create_flow_log_cloudwatch_iam_role" {
  description = "Create IAM role for flow logs to CloudWatch. Auto-enabled in prod."
  type        = bool
  default     = false
}

variable "flow_log_destination_type" {
  description = "Flow log destination: cloud-watch-logs, s3, or kinesis-data-firehose"
  type        = string
  default     = "cloud-watch-logs"
}

variable "flow_log_destination_arn" {
  description = "ARN of CloudWatch log group or S3 bucket for flow logs"
  type        = string
  default     = ""
}

variable "flow_log_traffic_type" {
  description = "Traffic type to capture: ACCEPT, REJECT, or ALL"
  type        = string
  default     = "ALL"
}

variable "flow_log_max_aggregation_interval" {
  description = "Max interval in seconds for flow log aggregation: 60 or 600"
  type        = number
  default     = 600
}

variable "flow_log_cloudwatch_iam_role_arn" {
  description = "Existing IAM role ARN for flow logs to CloudWatch"
  type        = string
  default     = ""
}

variable "flow_log_cloudwatch_iam_role_conditions" {
  description = "Additional conditions for the CloudWatch role assumption policy"
  type = list(object({
    test     = string
    variable = string
    values   = list(string)
  }))
  default = []
}

variable "flow_log_cloudwatch_log_group_class" {
  description = "Log class: STANDARD or INFREQUENT_ACCESS"
  type        = string
  default     = null
}

variable "flow_log_cloudwatch_log_group_kms_key_id" {
  description = "KMS key ARN to encrypt flow log CloudWatch log group"
  type        = string
  default     = null
}

variable "flow_log_cloudwatch_log_group_name_prefix" {
  description = "Name prefix for CloudWatch log group for flow logs"
  type        = string
  default     = "/aws/vpc-flow-log/"
}

variable "flow_log_cloudwatch_log_group_name_suffix" {
  description = "Name suffix for CloudWatch log group for flow logs"
  type        = string
  default     = ""
}

variable "flow_log_cloudwatch_log_group_retention_in_days" {
  description = "Days to retain flow log events in CloudWatch"
  type        = number
  default     = null
}

variable "flow_log_cloudwatch_log_group_skip_destroy" {
  description = "Prevent log group deletion on destroy"
  type        = bool
  default     = false
}

variable "flow_log_deliver_cross_account_role" {
  description = "IAM role ARN to publish flow logs across accounts"
  type        = string
  default     = null
}

variable "flow_log_file_format" {
  description = "Flow log format: plain-text or parquet"
  type        = string
  default     = null
}

variable "flow_log_hive_compatible_partitions" {
  description = "Use Hive-compatible prefixes for S3 flow logs"
  type        = bool
  default     = false
}

variable "flow_log_log_format" {
  description = "Custom fields to include in the flow log record"
  type        = string
  default     = null
}

variable "flow_log_per_hour_partition" {
  description = "Partition flow logs per hour in S3"
  type        = bool
  default     = false
}

variable "vpc_flow_log_iam_policy_name" {
  description = "Name of the IAM policy for flow logs"
  type        = string
  default     = "vpc-flow-log-to-cloudwatch"
}

variable "vpc_flow_log_iam_policy_use_name_prefix" {
  description = "Use flow log IAM policy name as prefix"
  type        = bool
  default     = true
}

variable "vpc_flow_log_iam_role_name" {
  description = "Name of the IAM role for flow logs"
  type        = string
  default     = "vpc-flow-log-role"
}

variable "vpc_flow_log_iam_role_path" {
  description = "Path for the VPC Flow Log IAM role"
  type        = string
  default     = null
}

variable "vpc_flow_log_iam_role_use_name_prefix" {
  description = "Use flow log IAM role name as prefix"
  type        = bool
  default     = true
}

variable "vpc_flow_log_permissions_boundary" {
  description = "ARN of permissions boundary for VPC Flow Log IAM role"
  type        = string
  default     = null
}

variable "vpc_flow_log_tags" {
  description = "Additional tags for VPC Flow Logs"
  type        = map(string)
  default     = {}
}

################################################################################
# VPC Block Public Access
################################################################################

variable "vpc_block_public_access_exclusions" {
  description = "Map of VPC block public access exclusions"
  type        = map(any)
  default     = {}
}

variable "vpc_block_public_access_options" {
  description = "Map of VPC block public access options"
  type        = map(string)
  default     = {}
}

################################################################################
# IPAM
################################################################################

variable "use_ipam_pool" {
  description = "Use IPAM pool for CIDR allocation"
  type        = bool
  default     = false
}

variable "ipv4_ipam_pool_id" {
  description = "ID of an IPv4 IPAM pool for VPC CIDR allocation"
  type        = string
  default     = null
}

variable "ipv4_netmask_length" {
  description = "Netmask length for IPv4 CIDR from IPAM pool"
  type        = number
  default     = null
}

variable "ipv6_cidr" {
  description = "IPv6 CIDR block from IPAM pool"
  type        = string
  default     = null
}

variable "ipv6_cidr_block_network_border_group" {
  description = "Network border group for IPv6 CIDR block"
  type        = string
  default     = null
}

variable "ipv6_ipam_pool_id" {
  description = "IPAM pool ID for IPv6"
  type        = string
  default     = null
}

variable "ipv6_netmask_length" {
  description = "Netmask length for IPv6 CIDR from IPAM pool. Valid value: 56"
  type        = number
  default     = null
}

################################################################################
# Customer Owned IP (Outpost)
################################################################################

variable "customer_owned_ipv4_pool" {
  description = "Customer owned IPv4 address pool for Outpost subnets"
  type        = string
  default     = null
}

variable "map_customer_owned_ip_on_launch" {
  description = "Assign customer owned IP on launch for Outpost subnets"
  type        = bool
  default     = false
}
