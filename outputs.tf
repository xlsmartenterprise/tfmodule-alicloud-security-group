output "security_group_id" {
  value = alicloud_security_group.sg.id
}

output "security_group_name" {
  value = alicloud_security_group.sg.security_group_name
}