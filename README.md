# tfmodule-alicloud-security-group

Terraform module for creating and managing Alibaba Cloud Security Groups with configurable security group rules.

## Features

- Creates Security Group within specified VPC
- Supports multiple ingress rules configuration
- Flexible rule parameters (IP protocol, port range, CIDR, priority)
- Support for both CIDR-based and Security Group-based rules
- Configurable NIC type and policy settings
- Simple output for Security Group ID and name

## Usage

### Basic Example
```hcl
module "security_group" {
  source = "github.com/xlsmartenterprise/tfmodule-alicloud-security-group"

  vpc_id              = "vpc-abc123456"
  security_group_name = "web-server-sg"
  description         = "Security group for web servers"

  ingress_rules = [
    {
      type        = "ingress"
      ip_protocol = "tcp"
      port_range  = "80/80"
      cidr_ip     = "0.0.0.0/0"
      priority    = 1
    },
    {
      type        = "ingress"
      ip_protocol = "tcp"
      port_range  = "443/443"
      cidr_ip     = "0.0.0.0/0"
      priority    = 1
    }
  ]
}
```

### Example with Security Group Source
```hcl
module "security_group" {
  source = "github.com/xlsmartenterprise/tfmodule-alicloud-security-group"

  vpc_id              = "vpc-abc123456"
  security_group_name = "database-sg"
  description         = "Security group for database servers"

  ingress_rules = [
    {
      type                     = "ingress"
      ip_protocol              = "tcp"
      port_range               = "3306/3306"
      source_security_group_id = "sg-xyz789012"
      priority                 = 1
    }
  ]
}
```

### Example with Multiple Protocols
```hcl
module "security_group" {
  source = "github.com/xlsmartenterprise/tfmodule-alicloud-security-group"

  vpc_id              = "vpc-abc123456"
  security_group_name = "multi-protocol-sg"
  description         = "Security group with multiple protocols"

  ingress_rules = [
    {
      type        = "ingress"
      ip_protocol = "tcp"
      port_range  = "80/80"
      cidr_ip     = "0.0.0.0/0"
    },
    {
      type        = "ingress"
      ip_protocol = "udp"
      port_range  = "53/53"
      cidr_ip     = "10.0.0.0/16"
    },
    {
      type        = "ingress"
      ip_protocol = "icmp"
      port_range  = "-1/-1"
      cidr_ip     = "10.0.0.0/16"
    }
  ]
}
```

## Inputs

| Name | Description | Type | Default | Required |
|------|-------------|------|---------|:--------:|
| vpc_id | VPC ID where the security group will be created | `string` | n/a | yes |
| security_group_name | Name of the security group | `string` | n/a | yes |
| description | Description of the security group | `string` | `""` | no |
| ingress_rules | List of ingress rules to apply to the security group | `list(object)` | `[]` | no |

### Ingress Rules Object Structure

| Name | Description | Type | Default | Required |
|------|-------------|------|---------|:--------:|
| type | Rule type (ingress or egress) | `string` | n/a | yes |
| ip_protocol | IP protocol (tcp, udp, icmp, gre, all) | `string` | n/a | yes |
| port_range | Port range (format: start/end, e.g., "80/80" or "1/65535") | `string` | n/a | yes |
| nic_type | Network interface type (internet or intranet) | `string` | `"intranet"` | no |
| policy | Authorization policy (accept or drop) | `string` | `"accept"` | no |
| priority | Priority of the rule (1-100, lower number = higher priority) | `number` | `1` | no |
| cidr_ip | Source IP address range in CIDR notation | `string` | `null` | no |
| source_security_group_id | Source security group ID | `string` | `null` | no |

## Outputs

| Name | Description |
|------|-------------|
| security_group_id | The ID of the created security group |
| security_group_name | The name of the created security group |

## Requirements

| Name | Version |
|------|---------|
| terraform | >= 1.5.0 |
| alicloud | >= 1.260.1, < 2.0.0 |

## Notes

- Either `cidr_ip` or `source_security_group_id` must be specified for each rule, but not both
- Port range format: "start_port/end_port" (e.g., "80/80" for single port, "1/65535" for all ports)
- For ICMP protocol, use port_range "-1/-1"
- Priority range is 1-100, where 1 is the highest priority
- Default NIC type is "intranet" for VPC networks

## Changelog

See [CHANGELOG.md](./CHANGELOG.md) for version history and changes.