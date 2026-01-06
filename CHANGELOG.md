# Changelog

All notable changes to this project will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.0.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [1.0.0] - 2026-01-06

### Added
- Initial release of Alibaba Cloud Security Group Terraform module
- Support for creating security groups within VPC
- Configurable security group name and description
- Support for multiple ingress rules configuration
- Support for various IP protocols (tcp, udp, icmp, gre, all)
- Flexible port range configuration
- Support for CIDR-based rules
- Support for Security Group-based rules
- Configurable rule priority (1-100)
- Configurable NIC type (internet/intranet)
- Configurable policy (accept/drop)
- Output for Security Group ID
- Output for Security Group name