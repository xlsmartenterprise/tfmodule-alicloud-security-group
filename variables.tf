variable "vpc_id" {
  type        = string
  description = "VPC ID"
}

variable "security_group_name" {
  type        = string
  description = "Name of the security group"
}

variable "description" {
  type        = string
  description = "Description of the security group"
  default     = ""
}

variable "ingress_rules" {
  type = list(object({
    type                     = string
    ip_protocol              = string
    nic_type                 = optional(string)
    policy                   = optional(string)
    port_range               = string
    priority                 = optional(number)
    cidr_ip                  = optional(string)
    source_security_group_id = optional(string)
  }))
  description = "List of ingress rules"
  default     = []
}