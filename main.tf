# Create Security Group
resource "alicloud_security_group" "sg" {
  vpc_id              = var.vpc_id
  security_group_name = var.security_group_name
  description         = var.description
}

# Create Security Group Rules
resource "alicloud_security_group_rule" "rules" {
  for_each = { for idx, rule in var.ingress_rules : "${rule.type}-${idx}" => rule }
  
  type              = each.value.type
  ip_protocol       = each.value.ip_protocol
  nic_type          = lookup(each.value, "nic_type", "intranet")
  policy            = lookup(each.value, "policy", "accept")
  port_range        = each.value.port_range
  priority          = lookup(each.value, "priority", 1)
  security_group_id = alicloud_security_group.sg.id
  cidr_ip           = lookup(each.value, "cidr_ip", null)
  source_security_group_id = lookup(each.value, "source_security_group_id", null)
}