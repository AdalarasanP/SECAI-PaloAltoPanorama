aws_region_east = "us-east-1"
aws_region_west = "us-west-2"

vpc_id_east = "vpc-0f1fd456051b4d4b4"
vpc_id_west = "vpc-070e800d383cfcb46"

subnet_id_east = "subnet-00f745b51dc824811"
subnet_id_west = "subnet-02711f15142da93cd"

ami_id_east = "ami-0d016c7e722bdf4a5"
ami_id_west = "ami-0345189841d65bae9"

instance_type = "m5.16xlarge"

key_pair_east = "dev-panorama-east"
key_pair_west = "dev-panorama-west"

panorama_name_east = "AWSUE1-VM-DEVPAN01"
panorama_name_west = "AWSUW2-VM-DEVPAN02"

ip_address_east = "10.215.190.33"
ip_address_west = "10.215.160.34"

root_volume_type = "gp2"
root_volume_size = 224
# root_volume_encrypted       = true
# root_volume_kms_key_id_east = "arn:aws:kms:us-east-1:767398107153:key/41600618-616c-41e7-b12d-b9f8d997ab24"
# root_volume_kms_key_id_west = "arn:aws:kms:us-west-2:767398107153:key/644956fe-80b1-48e3-b0a0-88f7ed464600"
# root_volume_device_name     = "/dev/xvda"
location_east = "aws-east-1"
location_west = "aws-west-2"

expand_prefix_lists_to_cidrs = true

environment  = "dev"
nonGamiEc2   = "allow"
createdby    = "vgaiy407"
dud          = "52529967360"
department   = "NetDevOps-SRE"
accenture_ru = "n"
owner        = "Matthew Barczak"
domain       = "Network"
project      = "SS-NSEE"
cloudservice = "no_tier0_ec2"

security_group_ingress_east = [
  {
    description     = "Allow MINDSECURE (GRAFFANA) servers to access Panorama" #2 entries
    from_port       = 443
    to_port         = 443
    protocol        = "tcp"
    prefix_list     = ["powerbi"]
    cidr_blocks     = []
    security_groups = []
  },
  {
    description     = "Allow all traffic between Panorama VM at East and West region for HA" #1 entry
    from_port       = 0
    to_port         = 0
    protocol        = "-1"
    cidr_blocks     = ["10.216.160.32/32"]
    prefix_list     = []
    security_groups = []
  },
  {
    description     = "Allow SAI to monitor Panorama" #5 entries
    from_port       = 8
    to_port         = 0
    protocol        = "icmp"
    prefix_list     = ["sai_monitoring"]
    cidr_blocks     = []
    security_groups = []
  },
  {
    description     = "Allow SAI to monitor Panorama" #5 entries
    from_port       = 161
    to_port         = 161
    protocol        = "tcp"
    prefix_list     = ["sai_monitoring"]
    cidr_blocks     = []
    security_groups = []
  },
  {
    description     = "Allow SAI to monitor Panorama" #5 entries
    from_port       = 161
    to_port         = 161
    protocol        = "udp"
    prefix_list     = ["sai_monitoring"]
    cidr_blocks     = []
    security_groups = []
  },
  {
    description     = "Allow Strata Logging Services" #1 entry
    from_port       = 444
    to_port         = 444
    protocol        = "tcp"
    cidr_blocks     = ["0.0.0.0/0"]
    prefix_list     = []
    security_groups = []
  },
  {
    description     = "Allow NetMRI to access Panorama" #10 entries
    from_port       = 161
    to_port         = 161
    protocol        = "udp"
    prefix_list     = ["net_mri"]
    cidr_blocks     = []
    security_groups = []
  },
  {
    description     = "Allow Ansible to access Panorama" #6 entries
    from_port       = 443
    to_port         = 443
    protocol        = "tcp"
    prefix_list     = ["aws_ansible_servers"]
    cidr_blocks     = []
    security_groups = []
  },
  {
    description     = "Allow Service-Now Mid Servers" #2 entries
    from_port       = 22
    to_port         = 22
    protocol        = "tcp"
    prefix_list     = ["service_now_mid_servers"]
    cidr_blocks     = []
    security_groups = []
  },
  {
    description     = "Allow Service-Now Mid Servers" #2 entries
    from_port       = 161
    to_port         = 161
    protocol        = "udp"
    prefix_list     = ["service_now_mid_servers"]
    cidr_blocks     = []
    security_groups = []
  },
  {
    description     = "Allow Panorama Admins to access Panorama" #15 entries
    from_port       = 22
    to_port         = 22
    protocol        = "tcp"
    prefix_list     = ["network_admins"]
    cidr_blocks     = []
    security_groups = []
  },
  {
    description     = "Allow Panorama Admins to access Panorama" #16 entries
    from_port       = 443
    to_port         = 443
    protocol        = "tcp"
    prefix_list     = ["network_admins"]
    cidr_blocks     = []
    security_groups = []
  },
  {
    description     = "Allow FireMon Data Collectors to access Panorama" #6 entries
    from_port       = 443
    to_port         = 443
    protocol        = "tcp"
    prefix_list     = ["firemon_data_collectors"]
    cidr_blocks     = []
    security_groups = []
  },
  {
    description     = "Allow FireMon Data Collectors to access Panorama" #6 entries
    from_port       = 22
    to_port         = 22
    protocol        = "tcp"
    prefix_list     = ["firemon_data_collectors"]
    cidr_blocks     = []
    security_groups = []
  },
  {
    description     = "Allow Secret Server to rotate breakglass" #4 entries
    from_port       = 22
    to_port         = 22
    protocol        = "tcp"
    prefix_list     = ["secret_server"]
    cidr_blocks     = []
    security_groups = []
  }
]

security_group_egress_east = [
  {
    description = "All traffic"
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }
]

security_group_ingress_west = [
  {
    description     = "Allow MINDSECURE (GRAFFANA) servers to access Panorama" #2 entries
    from_port       = 443
    to_port         = 443
    protocol        = "tcp"
    prefix_list     = ["powerbi"]
    cidr_blocks     = []
    security_groups = []
  },
  {
    description     = "Allow all traffic between Panorama VM at East and West region for HA" #1 entry
    from_port       = 0
    to_port         = 0
    protocol        = "-1"
    cidr_blocks     = ["10.215.190.31/32"]
    prefix_list     = []
    security_groups = []
  },
  {
    description     = "Allow SAI to monitor Panorama" #5 entries
    from_port       = 8
    to_port         = 0
    protocol        = "icmp"
    prefix_list     = ["sai_monitoring"]
    cidr_blocks     = []
    security_groups = []
  },
  {
    description     = "Allow SAI to monitor Panorama" #5 entries
    from_port       = 161
    to_port         = 161
    protocol        = "tcp"
    prefix_list     = ["sai_monitoring"]
    cidr_blocks     = []
    security_groups = []
  },
  {
    description     = "Allow SAI to monitor Panorama" #5 entries
    from_port       = 161
    to_port         = 161
    protocol        = "udp"
    prefix_list     = ["sai_monitoring"]
    cidr_blocks     = []
    security_groups = []
  },
  {
    description     = "Allow Strata Logging Services" #1 entry
    from_port       = 444
    to_port         = 444
    protocol        = "tcp"
    cidr_blocks     = ["0.0.0.0/0"]
    prefix_list     = []
    security_groups = []
  },
  {
    description     = "Allow NetMRI to access Panorama" #10 entries
    from_port       = 161
    to_port         = 161
    protocol        = "udp"
    prefix_list     = ["net_mri"]
    cidr_blocks     = []
    security_groups = []
  },
  {
    description     = "Allow Ansible to access Panorama" #6 entries
    from_port       = 443
    to_port         = 443
    protocol        = "tcp"
    prefix_list     = ["aws_ansible_servers"]
    cidr_blocks     = []
    security_groups = []
  },
  {
    description     = "Allow Service-Now Mid Servers" #5 entries
    from_port       = 22
    to_port         = 22
    protocol        = "tcp"
    prefix_list     = ["service_now_mid_servers"]
    cidr_blocks     = []
    security_groups = []
  },
  {
    description     = "Allow Service-Now Mid Servers" #5 entries
    from_port       = 161
    to_port         = 161
    protocol        = "udp"
    prefix_list     = ["service_now_mid_servers"]
    cidr_blocks     = []
    security_groups = []
  },
  {
    description     = "Allow Panorama Admins to access Panorama" #15 entries
    from_port       = 22
    to_port         = 22
    protocol        = "tcp"
    prefix_list     = ["network_admins"]
    cidr_blocks     = []
    security_groups = []
  },
  {
    description     = "Allow Panorama Admins to access Panorama" #15 entries
    from_port       = 443
    to_port         = 443
    protocol        = "tcp"
    prefix_list     = ["network_admins"]
    cidr_blocks     = []
    security_groups = []
  },
  {
    description     = "Allow FireMon Data Collectors to access Panorama" #6 entries
    from_port       = 443
    to_port         = 443
    protocol        = "tcp"
    prefix_list     = ["firemon_data_collectors"]
    cidr_blocks     = []
    security_groups = []
  },
  {
    description     = "Allow FireMon Data Collectors to access Panorama" #6 entries
    from_port       = 22
    to_port         = 22
    protocol        = "tcp"
    prefix_list     = ["firemon_data_collectors"]
    cidr_blocks     = []
    security_groups = []
  },
  {
    description     = "Allow Secret Server to rotate breakglass" #4 entries
    from_port       = 22
    to_port         = 22
    protocol        = "tcp"
    prefix_list     = ["secret_server"]
    cidr_blocks     = []
    security_groups = []
  }
]

security_group_egress_west = [
  {
    description = "All traffic"
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }
]