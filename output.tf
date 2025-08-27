output "east_expanded_rule_count" {
  value = var.expand_prefix_lists_to_cidrs ? length(local.ingress_east_expanded) : null
}

output "west_expanded_rule_count" {
  value = var.expand_prefix_lists_to_cidrs ? length(local.ingress_west_expanded) : null
}

output "east_pl_max_entries" {
  value = local.pl_max_east
}

output "west_pl_max_entries" {
  value = local.pl_max_west
}

output "east_estimated_rule_count_if_pl_full" {
  value = local.east_estimated_rule_count_if_pl_full
}

output "west_estimated_rule_count_if_pl_full" {
  value = local.west_estimated_rule_count_if_pl_full
}

# output "east_estimated_rule_count_if_pl_full" {
#     value = local.east_estimated_rule_count_max
# }

# output "west_estimated_rule_count_if_pl_full" {
#     value = local.west_estimated_rule_count_max
# }

output "east_estimated_sg_count_if_pl_full" {
  value = local.east_estimated_sg_count_if_pl_full
}

output "west_estimated_sg_count_if_pl_full" {
  value = local.west_estimated_sg_count_if_pl_full
}


# # output "east_pl_size" {
# #   value = {
# #     powerbi                 = length(data.aws_ec2_managed_prefix_list.powerbi_east.entries)
# #     sai_monitoring          = length(data.aws_ec2_managed_prefix_list.sai_monitoring_east.entries)
# #     net_mri                 = length(data.aws_ec2_managed_prefix_list.net_mri_east.entries)
# #     ansible_servers         = length(data.aws_ec2_managed_prefix_list.aws_ansible_servers_east.entries)
# #     service_now_mid_servers = length(data.aws_ec2_managed_prefix_list.service_now_mid_servers_east.entries)
# #     network_admins          = length(data.aws_ec2_managed_prefix_list.network_admins_east.entries)
# #     firemon_data_collector  = length(data.aws_ec2_managed_prefix_list.firemon_data_collectors_east.entries)
# #     secret_serve            = length(data.aws_ec2_managed_prefix_list.secret_server_east.entries)
# #   }
# # }

# # output "west_pl_size" {
# #   value = {
# #     powerbi                 = length(data.aws_ec2_managed_prefix_list.powerbi_west.entries)
# #     sai_monitoring          = length(data.aws_ec2_managed_prefix_list.sai_monitoring_west.entries)
# #     net_mri                 = length(data.aws_ec2_managed_prefix_list.net_mri_west.entries)
# #     ansible_servers         = length(data.aws_ec2_managed_prefix_list.aws_ansible_servers_west.entries)
# #     service_now_mid_servers = length(data.aws_ec2_managed_prefix_list.service_now_mid_servers_west.entries)
# #     network_admins          = length(data.aws_ec2_managed_prefix_list.network_admins_west.entries)
# #     firemon_data_collector  = length(data.aws_ec2_managed_prefix_list.firemon_data_collectors_west.entries)
# #     secret_serve            = length(data.aws_ec2_managed_prefix_list.secret_server_west.entries)
# #   }
# # }