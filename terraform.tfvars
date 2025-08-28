aws_region_east = "us-east-1"
aws_region_west = "us-west-2"

vpc_id_east = "vpc-0c285b873c05ac396"
vpc_id_west = "vpc-0da179be62149e7a1"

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

root_volume_size = 224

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
    description     = "Allow MINDSECURE (GRAFFANA) servers to access Panorama" #1
    from_port       = 443
    to_port         = 443
    protocol        = "tcp"
    prefix_list     = ["POWERBI"]
    cidr_blocks     = []
    security_groups = []
  },
  {
    description     = "Allow all traffic between Panorama VM at East and West region for HA" #1
    from_port       = 0
    to_port         = 0
    protocol        = "-1"
    cidr_blocks     = ["10.216.160.32/32"]
    prefix_list     = []
    security_groups = []
  },
  {
    description     = "Allow SAI to monitor Panorama"  #?
    from_port       = 8
    to_port         = 0
    protocol        = "icmp"
    prefix_list     = ["SAI-Monitoring"]
    cidr_blocks     = []
    security_groups = []
  },
  {
    description     = "Allow SAI to monitor Panorama" #?
    from_port       = 161
    to_port         = 161
    protocol        = "tcp"
    prefix_list     = ["SAI-Monitoring"]
    cidr_blocks     = []
    security_groups = []
  },
  {
    description     = "Allow SAI to monitor Panorama" #?
    from_port       = 161
    to_port         = 161
    protocol        = "udp"
    prefix_list     = ["SAI-Monitoring"]
    cidr_blocks     = []
    security_groups = []
  },
  {
    description     = "Allow Strata Logging Services" #1
    from_port       = 444
    to_port         = 444
    protocol        = "tcp"
    cidr_blocks     = ["0.0.0.0/0"]
    prefix_list     = []
    security_groups = []
  },
  {
    description     = "Allow NetMRI to access Panorama" #1
    from_port       = 161
    to_port         = 161
    protocol        = "udp"
    prefix_list     = ["NetMRI"]
    cidr_blocks     = []
    security_groups = []
  },
  {
    description     = "Allow Ansible to access Panorama" #1
    from_port       = 443
    to_port         = 443
    protocol        = "tcp"
    prefix_list     = ["AWS Ansible Servers"]
    cidr_blocks     = []
    security_groups = []
  },
  {
    description     = "Allow Service-Now Mid Servers" #1
    from_port       = 22
    to_port         = 22
    protocol        = "tcp"
    prefix_list     = ["Service-Now MID Servers"]
    cidr_blocks     = []
    security_groups = []
  },
  {
    description     = "Allow Service-Now Mid Servers" #1
    from_port       = 161
    to_port         = 161
    protocol        = "udp"
    prefix_list     = ["Service-Now MID Servers"]
    cidr_blocks     = []
    security_groups = []
  },
  {
    description     = "Allow Panorama Admins to access Panorama" #1
    from_port       = 22
    to_port         = 22
    protocol        = "tcp"
    prefix_list     = ["Network admins"]
    cidr_blocks     = []
    security_groups = []
  },
  {
    description     = "Allow Panorama Admins to access Panorama" #1
    from_port       = 443
    to_port         = 443
    protocol        = "tcp"
    prefix_list     = ["Network admins"]
    cidr_blocks     = []
    security_groups = []
  },
  {
    description     = "Allow FireMon Data Collectors to access Panorama" #1 only 2 in this, remaining 2 in 2
    from_port       = 443
    to_port         = 443
    protocol        = "tcp"
    prefix_list     = ["FireMon Data Collectors"]
    cidr_blocks     = []
    security_groups = []
  },
  {
    description     = "Allow FireMon Data Collectors to access Panorama" #2
    from_port       = 22
    to_port         = 22
    protocol        = "tcp"
    prefix_list     = ["FireMon Data Collectors"]
    cidr_blocks     = []
    security_groups = []
  },
  {
    description     = "Allow Secret Server to rotate breakglass" #2
    from_port       = 22
    to_port         = 22
    protocol        = "tcp"
    prefix_list     = ["Secret Server"]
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
    description     = "Allow MINDSECURE (GRAFFANA) servers to access Panorama"
    from_port       = 443
    to_port         = 443
    protocol        = "tcp"
    prefix_list     = ["POWERBI"]
    cidr_blocks     = []
    security_groups = []
  },
  {
    description     = "Allow all traffic between Panorama VM at East and West region for HA" 
    from_port       = 0
    to_port         = 0
    protocol        = "-1"
    cidr_blocks     = ["10.215.190.31/32"]
    prefix_list     = []
    security_groups = []
  },
  {
    description     = "Allow SAI to monitor Panorama"
    from_port       = 8
    to_port         = 0
    protocol        = "icmp"
    prefix_list     = ["SAI-Monitoring"]
    cidr_blocks     = []
    security_groups = []
  },
  {
    description     = "Allow SAI to monitor Panorama"
    from_port       = 161
    to_port         = 161
    protocol        = "tcp"
    prefix_list     = ["SAI-Monitoring"]
    cidr_blocks     = []
    security_groups = []
  },
  {
    description     = "Allow SAI to monitor Panorama"
    from_port       = 161
    to_port         = 161
    protocol        = "udp"
    prefix_list     = ["SAI-Monitoring"]
    cidr_blocks     = []
    security_groups = []
  },
  {
    description     = "Allow Strata Logging Services"
    from_port       = 444
    to_port         = 444
    protocol        = "tcp"
    cidr_blocks     = ["0.0.0.0/0"]
    prefix_list     = []
    security_groups = []
  },
  {
    description     = "Allow NetMRI to access Panorama"
    from_port       = 161
    to_port         = 161
    protocol        = "udp"
    prefix_list     = ["NetMRI"]
    cidr_blocks     = []
    security_groups = []
  },
  {
    description     = "Allow Ansible to access Panorama"
    from_port       = 443
    to_port         = 443
    protocol        = "tcp"
    prefix_list     = ["AWS Ansible Servers"]
    cidr_blocks     = []
    security_groups = []
  },
  {
    description     = "Allow Service-Now Mid Servers"
    from_port       = 22
    to_port         = 22
    protocol        = "tcp"
    prefix_list     = ["Service-Now MID Servers"]
    cidr_blocks     = []
    security_groups = []
  },
  {
    description     = "Allow Service-Now Mid Servers"
    from_port       = 161
    to_port         = 161
    protocol        = "udp"
    prefix_list     = ["Service-Now MID Servers"]
    cidr_blocks     = []
    security_groups = []
  },
  {
    description     = "Allow Panorama Admins to access Panorama"
    from_port       = 22
    to_port         = 22
    protocol        = "tcp"
    prefix_list     = ["Network admins"]
    cidr_blocks     = []
    security_groups = []
  },
  {
    description     = "Allow Panorama Admins to access Panorama"
    from_port       = 443
    to_port         = 443
    protocol        = "tcp"
    prefix_list     = ["Network admins"]
    cidr_blocks     = []
    security_groups = []
  },
  {
    description     = "Allow FireMon Data Collectors to access Panorama"
    from_port       = 443
    to_port         = 443
    protocol        = "tcp"
    prefix_list     = ["FireMon Data Collectors"]
    cidr_blocks     = []
    security_groups = []
  },
  {
    description     = "Allow FireMon Data Collectors to access Panorama"
    from_port       = 22
    to_port         = 22
    protocol        = "tcp"
    prefix_list     = ["FireMon Data Collectors"]
    cidr_blocks     = []
    security_groups = []
  },
  {
    description     = "Allow Secret Server to rotate breakglass"
    from_port       = 22
    to_port         = 22
    protocol        = "tcp"
    prefix_list     = ["Secret Server"]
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