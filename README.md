# terraform-rohanmatre-vpc

Terraform wrapper module for AWS VPC — built on top of [terraform-aws-modules/vpc/aws](https://registry.terraform.io/modules/terraform-aws-modules/vpc/aws).

This wrapper adds:

- **Auto naming** → `rohanmatre-{environment}-{region}-vpc`
- **Auto tagging** → `Environment`, `Owner`, `GitHubRepo`, `ManagedBy`
- **Environment-aware NAT** → single NAT GW in dev/stage, one-per-AZ in prod
- **Environment-aware flow logs** → auto-enabled in prod
- **Input validation** → environment must be `dev`, `stage`, or `prod`
- **Safe defaults** → DNS enabled, IGW created, sensible CIDRs pre-filled

---

## Usage

### Basic (dev)

```hcl
module "vpc" {
  source  = "rohanmatre007dev-sys/vpc/rohanmatre"
  version = "1.0.0"

  environment = "dev"
}
```

### Advanced (prod)

```hcl
module "vpc" {
  source  = "rohanmatre007dev-sys/vpc/rohanmatre"
  version = "1.0.0"

  environment = "prod"
  cidr        = "10.10.0.0/16"

  azs              = ["ap-south-1a", "ap-south-1b", "ap-south-1c"]
  public_subnets   = ["10.10.1.0/24", "10.10.2.0/24", "10.10.3.0/24"]
  private_subnets  = ["10.10.11.0/24", "10.10.12.0/24", "10.10.13.0/24"]
  database_subnets = ["10.10.21.0/24", "10.10.22.0/24", "10.10.23.0/24"]

  enable_s3_endpoint       = true
  enable_dynamodb_endpoint = true

  tags = {
    Project = "my-platform"
  }
}
```

---

## Environment-Aware Behavior

| Setting           | dev / stage          | prod                           |
| ----------------- | -------------------- | ------------------------------ |
| NAT Gateway       | Single (cost saving) | One per AZ (high availability) |
| Flow Logs         | Off by default       | Auto-enabled                   |
| Flow Log IAM Role | Not created          | Auto-created                   |

---

## Inputs

| Name                       | Description                                 | Type           | Default                            |
| -------------------------- | ------------------------------------------- | -------------- | ---------------------------------- |
| `create`                   | Controls whether resources will be created  | `bool`         | `true`                             |
| `region`                   | AWS region                                  | `string`       | `"ap-south-1"`                     |
| `environment`              | Environment: dev, stage, prod               | `string`       | `"dev"`                            |
| `name`                     | VPC name. Auto-generated if null            | `string`       | `null`                             |
| `cidr`                     | VPC CIDR block                              | `string`       | `"10.0.0.0/16"`                    |
| `azs`                      | Availability zones. Auto-derived if empty   | `list(string)` | `[]`                               |
| `public_subnets`           | CIDR blocks for public subnets              | `list(string)` | `["10.0.1.0/24", "10.0.2.0/24"]`   |
| `private_subnets`          | CIDR blocks for private subnets             | `list(string)` | `["10.0.11.0/24", "10.0.12.0/24"]` |
| `database_subnets`         | CIDR blocks for database subnets            | `list(string)` | `[]`                               |
| `intra_subnets`            | CIDR blocks for intra subnets (no internet) | `list(string)` | `[]`                               |
| `enable_nat_gateway`       | Provision NAT Gateways                      | `bool`         | `true`                             |
| `enable_s3_endpoint`       | Enable free S3 Gateway endpoint             | `bool`         | `false`                            |
| `enable_dynamodb_endpoint` | Enable free DynamoDB Gateway endpoint       | `bool`         | `false`                            |
| `enable_flow_log`          | Enable VPC Flow Logs                        | `bool`         | `false`                            |
| `enable_vpn_gateway`       | Create VPN Gateway                          | `bool`         | `false`                            |
| `tags`                     | Additional tags merged with common tags     | `map(string)`  | `{}`                               |

Full list: [variables.tf](variables.tf)

---

## Outputs

| Name                         | Description                 | Consumed By               |
| ---------------------------- | --------------------------- | ------------------------- |
| `vpc_id`                     | ID of the VPC               | SG, EC2, RDS, Lambda, ALB |
| `vpc_cidr_block`             | CIDR block of the VPC       | SG rules                  |
| `public_subnet_ids`          | List of public subnet IDs   | ALB                       |
| `private_subnet_ids`         | List of private subnet IDs  | EC2, Lambda, ECS          |
| `database_subnet_ids`        | List of database subnet IDs | RDS                       |
| `database_subnet_group_name` | RDS subnet group name       | RDS wrapper               |
| `nat_public_ips`             | Public IPs of NAT Gateways  | External firewall rules   |
| `igw_id`                     | Internet Gateway ID         | Route tables              |
| `azs`                        | Availability zones used     | All other wrappers        |
| `default_security_group_id`  | Default SG ID               | Reference                 |

Full list: [outputs.tf](outputs.tf)

---

## Notes

- Auto-generates name as `rohanmatre-{environment}-{region}-vpc`
- Merges tags with `{Environment, Owner=rohanmatre, GitHubRepo, ManagedBy=terraform}`
- Upstream module: [terraform-aws-modules/vpc/aws ~> 6.28](https://registry.terraform.io/modules/terraform-aws-modules/vpc/aws)
- Default region: `ap-south-1`

---

## Requirements

| Name      | Version  |
| --------- | -------- |
| terraform | >= 1.5.7 |
| aws       | >= 6.28  |
