aws_region_east = "REPLACE_ME_AWS_REGION_EAST"
aws_region_west = "REPLACE_ME_AWS_REGION_WEST"

vpc_id_east = "REPLACE_ME_VPC_ID_EAST"
vpc_id_west = "REPLACE_ME_VPC_ID_WEST"

subnet_id_east = "REPLACE_ME_SUBNET_ID_EAST"
subnet_id_west = "REPLACE_ME_SUBNET_ID_WEST"

ami_id_east = "REPLACE_ME_AMI_ID_EAST"
ami_id_west = "REPLACE_ME_AMI_ID_WEST"

instance_type = "REPLACE_ME_INSTANCE_TYPE"

key_pair_east = "REPLACE_ME_KEY_PAIR_EAST"
key_pair_west = "REPLACE_ME_KEY_PAIR_WEST"

panorama_name_east = "REPLACE_ME_PANORAMA_NAME_EAST"
panorama_name_west = "REPLACE_ME_PANORAMA_NAME_WEST"

ip_address_east = "REPLACE_ME_PRIVATE_IP_EAST"
ip_address_west = "REPLACE_ME_PRIVATE_IP_WEST"

root_volume_size = 224

location_east = "REPLACE_ME_LOCATION_EAST"
location_west = "REPLACE_ME_LOCATION_WEST"

expand_prefix_lists_to_cidrs = true
create_managed_sg            = false

environment  = "dev"
nonGamiEc2   = "allow"
createdby    = "REPLACE_ME_CREATED_BY"
dud          = "12345678901"
department   = "REPLACE_ME_DEPARTMENT"
accenture_ru = "n"
owner        = "REPLACE_ME_OWNER"
domain       = "REPLACE_ME_DOMAIN"
project      = "SECAI-PaloAltoPanorama"
cloudservice = "no_tier0_ec2"

security_group_ingress_east = [
  {
    description     = "Allow admin web access"
    from_port       = 443
    to_port         = 443
    protocol        = "tcp"
    prefix_list     = ["REPLACE_ME_PL_ADMINS"]
    cidr_blocks     = []
    security_groups = []
  },
  {
    description     = "Allow SSH admin access"
    from_port       = 22
    to_port         = 22
    protocol        = "tcp"
    prefix_list     = ["REPLACE_ME_PL_ADMINS"]
    cidr_blocks     = []
    security_groups = []
  },
  {
    description     = "Allow monitoring"
    from_port       = 161
    to_port         = 161
    protocol        = "udp"
    prefix_list     = ["REPLACE_ME_PL_MONITORING"]
    cidr_blocks     = []
    security_groups = []
  },
  {
    description     = "Allow Panorama peer traffic"
    from_port       = 0
    to_port         = 0
    protocol        = "-1"
    cidr_blocks     = ["REPLACE_ME_PEER_IP_WEST_CIDR"]
    prefix_list     = []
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
    description     = "Allow admin web access"
    from_port       = 443
    to_port         = 443
    protocol        = "tcp"
    prefix_list     = ["REPLACE_ME_PL_ADMINS"]
    cidr_blocks     = []
    security_groups = []
  },
  {
    description     = "Allow SSH admin access"
    from_port       = 22
    to_port         = 22
    protocol        = "tcp"
    prefix_list     = ["REPLACE_ME_PL_ADMINS"]
    cidr_blocks     = []
    security_groups = []
  },
  {
    description     = "Allow monitoring"
    from_port       = 161
    to_port         = 161
    protocol        = "udp"
    prefix_list     = ["REPLACE_ME_PL_MONITORING"]
    cidr_blocks     = []
    security_groups = []
  },
  {
    description     = "Allow Panorama peer traffic"
    from_port       = 0
    to_port         = 0
    protocol        = "-1"
    cidr_blocks     = ["REPLACE_ME_PEER_IP_EAST_CIDR"]
    prefix_list     = []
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