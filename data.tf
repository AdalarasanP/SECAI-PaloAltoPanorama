data "aws_ec2_managed_prefix_list" "powerbi_east" {
  provider = aws.east
  name     = "POWERBI"
}

data "aws_ec2_managed_prefix_list" "sai_monitoring_east" {
  provider = aws.east
  name     = "SAI-Monitoring"
}

data "aws_ec2_managed_prefix_list" "net_mri_east" {
  provider = aws.east
  name     = "NetMRI"
}

data "aws_ec2_managed_prefix_list" "aws_ansible_servers_east" {
  provider = aws.east
  name     = "AWS Ansible Servers"
}

data "aws_ec2_managed_prefix_list" "service_now_mid_servers_east" {
  provider = aws.east
  name     = "Service-Now MID Servers"
}

data "aws_ec2_managed_prefix_list" "network_admins_east" {
  provider = aws.east
  name     = "Network admins"
}

data "aws_ec2_managed_prefix_list" "firemon_data_collectors_east" {
  provider = aws.east
  name     = "FireMon Data Collectors"
}

data "aws_ec2_managed_prefix_list" "secret_server_east" {
  provider = aws.east
  name     = "Secret Server"
}

# data "aws_ec2_managed_prefix_list" "marriott_firewalls" {
#   name = "Marriott Firewalls"
# }

# # Expand to CIDR entries EAST
# data "aws_ec2_managed_prefix_list_entries" "powerbi_east" {
#   provider       = aws.east
#   prefix_list_id = data.aws_ec2_managed_prefix_list.powerbi_east.id
# }

# data "aws_ec2_managed_prefix_list_entries" "sai_monitoring_east" {
#   provider       = aws.east
#   prefix_list_id = data.aws_ec2_managed_prefix_list.sai_monitoring_east.id
# }

# data "aws_ec2_managed_prefix_list_entries" "net_mri_east" {
#   provider       = aws.east
#   prefix_list_id = data.aws_ec2_managed_prefix_list.net_mri_east.id
# }

# data "aws_ec2_managed_prefix_list_entries" "aws_ansible_servers_east" {
#   provider       = aws.east
#   prefix_list_id = data.aws_ec2_managed_prefix_list.aws_ansible_servers_east.id
# }

# data "aws_ec2_managed_prefix_list_entries" "service_now_mid_servers_east" {
#   provider       = aws.east
#   prefix_list_id = data.aws_ec2_managed_prefix_list.service_now_mid_servers_east.id
# }

# data "aws_ec2_managed_prefix_list_entries" "network_admins_east" {
#   provider       = aws.east
#   prefix_list_id = data.aws_ec2_managed_prefix_list.network_admins_east.id
# }

# data "aws_ec2_managed_prefix_list_entries" "firemon_data_collectors_east" {
#   provider       = aws.east
#   prefix_list_id = data.aws_ec2_managed_prefix_list.firemon_data_collectors_east.id
# }

# data "aws_ec2_managed_prefix_list_entries" "secret_server_east" {
#   provider       = aws.east
#   prefix_list_id = data.aws_ec2_managed_prefix_list.secret_server_east.id
# }

# WEST Region

data "aws_ec2_managed_prefix_list" "powerbi_west" {
  provider = aws.west
  name     = "POWERBI"
}

data "aws_ec2_managed_prefix_list" "sai_monitoring_west" {
  provider = aws.west
  name     = "SAI-Monitoring"
}

data "aws_ec2_managed_prefix_list" "net_mri_west" {
  provider = aws.west
  name     = "NetMRI"
}

data "aws_ec2_managed_prefix_list" "aws_ansible_servers_west" {
  provider = aws.west
  name     = "AWS Ansible Servers"
}

data "aws_ec2_managed_prefix_list" "service_now_mid_servers_west" {
  provider = aws.west
  name     = "Service-Now MID Servers"
}

data "aws_ec2_managed_prefix_list" "network_admins_west" {
  provider = aws.west
  name     = "Network admins"
}

data "aws_ec2_managed_prefix_list" "firemon_data_collectors_west" {
  provider = aws.west
  name     = "FireMon Data Collectors"
}

data "aws_ec2_managed_prefix_list" "secret_server_west" {
  provider = aws.west
  name     = "Secret Server"
}

# # Expand to CIDR entries WEST
# data "aws_ec2_managed_prefix_list_entries" "powerbi_west" {
#   provider       = aws.west
#   prefix_list_id = data.aws_ec2_managed_prefix_list.powerbi_west.id
# }

# data "aws_ec2_managed_prefix_list_entries" "sai_monitoring_west" {
#   provider       = aws.west
#   prefix_list_id = data.aws_ec2_managed_prefix_list.sai_monitoring_west.id
# }

# data "aws_ec2_managed_prefix_list_entries" "net_mri_west" {
#   provider       = aws.west
#   prefix_list_id = data.aws_ec2_managed_prefix_list.net_mri_west.id
# }

# data "aws_ec2_managed_prefix_list_entries" "aws_ansible_servers_west" {
#   provider       = aws.west
#   prefix_list_id = data.aws_ec2_managed_prefix_list.aws_ansible_servers_west.id
# }

# data "aws_ec2_managed_prefix_list_entries" "service_now_mid_servers_west" {
#   provider       = aws.west
#   prefix_list_id = data.aws_ec2_managed_prefix_list.service_now_mid_servers_west.id
# }

# data "aws_ec2_managed_prefix_list_entries" "network_admins_west" {
#   provider       = aws.west
#   prefix_list_id = data.aws_ec2_managed_prefix_list.network_admins_west.id
# }

# data "aws_ec2_managed_prefix_list_entries" "firemon_data_collectors_west" {
#   provider       = aws.west
#   prefix_list_id = data.aws_ec2_managed_prefix_list.firemon_data_collectors_west.id
# }

# data "aws_ec2_managed_prefix_list_entries" "secret_server_west" {
#   provider       = aws.west
#   prefix_list_id = data.aws_ec2_managed_prefix_list.secret_server_west.id
# }
