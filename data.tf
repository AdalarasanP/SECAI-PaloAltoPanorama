data "aws_ec2_managed_prefix_list" "powerbi_east" {
  provider = aws.east
  name     = "REPLACE_ME_PL_POWERBI"
}

data "aws_ec2_managed_prefix_list" "sai_monitoring_east" {
  provider = aws.east
  name     = "REPLACE_ME_PL_MONITORING"
}

data "aws_ec2_managed_prefix_list" "net_mri_east" {
  provider = aws.east
  name     = "REPLACE_ME_PL_NETMGMT"
}

data "aws_ec2_managed_prefix_list" "aws_ansible_servers_east" {
  provider = aws.east
  name     = "REPLACE_ME_PL_AUTOMATION"
}

data "aws_ec2_managed_prefix_list" "service_now_mid_servers_east" {
  provider = aws.east
  name     = "REPLACE_ME_PL_MID_SERVERS"
}

data "aws_ec2_managed_prefix_list" "network_admins_east" {
  provider = aws.east
  name     = "REPLACE_ME_PL_ADMINS"
}

data "aws_ec2_managed_prefix_list" "firemon_data_collectors_east" {
  provider = aws.east
  name     = "REPLACE_ME_PL_COLLECTORS"
}

data "aws_ec2_managed_prefix_list" "secret_server_east" {
  provider = aws.east
  name     = "REPLACE_ME_PL_SECRET_ACCESS"
}

# WEST Region

data "aws_ec2_managed_prefix_list" "powerbi_west" {
  provider = aws.west
  name     = "REPLACE_ME_PL_POWERBI"
}

data "aws_ec2_managed_prefix_list" "sai_monitoring_west" {
  provider = aws.west
  name     = "REPLACE_ME_PL_MONITORING"
}

data "aws_ec2_managed_prefix_list" "net_mri_west" {
  provider = aws.west
  name     = "REPLACE_ME_PL_NETMGMT"
}

data "aws_ec2_managed_prefix_list" "aws_ansible_servers_west" {
  provider = aws.west
  name     = "REPLACE_ME_PL_AUTOMATION"
}

data "aws_ec2_managed_prefix_list" "service_now_mid_servers_west" {
  provider = aws.west
  name     = "REPLACE_ME_PL_MID_SERVERS"
}

data "aws_ec2_managed_prefix_list" "network_admins_west" {
  provider = aws.west
  name     = "REPLACE_ME_PL_ADMINS"
}

data "aws_ec2_managed_prefix_list" "firemon_data_collectors_west" {
  provider = aws.west
  name     = "REPLACE_ME_PL_COLLECTORS"
}

data "aws_ec2_managed_prefix_list" "secret_server_west" {
  provider = aws.west
  name     = "REPLACE_ME_PL_SECRET_ACCESS"
}
