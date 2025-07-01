aws_region_east = "us-east-1"
aws_region_west = "us-west-2"

vpc_id_east = "vpc-?????????????????"
vpc_id_west = "vpc-?????????????????"

subnet_id_east = "subnet-??????"
subnet_id_west = "subnet-?????"

ami_id_east = "ami-????"
ami_id_west = "ami-????"

instance_type = "m5.16xlarge"

key_pair_east = 
key_pair_west = 

panorama_name_east = "AWSUE1-VM-????"
panorama_name_west = "AWSUW2-VM-PAN02"

ip_address_east = "10.????.????.31"
ip_address_west = "10.????.????.32"

root_volume_type            = "gp2"
root_volume_size            = 224
root_volume_encrypted       = true
root_volume_kms_key_id_east = "arn:aws:kms:us-east-1:????"
root_volume_kms_key_id_west = "arn:aws:kms:us-west-2:767398107153:key/644956fe-80b1-48e3-b0a0-88f7ed464600"
root_volume_device_name     = "/dev/xvda"

location_east = "aws-east-1"
location_east = "aws-west-2"

environment                 = "dev"
nonGamiEc2                  = "allow"
createdby    = "vgaiy407"
dud          = "52529967360"
department   = "NetDevOps-SRE"
accenture_ru = "n"
owner        = "Matthew Barczak"
domain       = "Network"
project      = "SS-NSEE"

security_group_ingress_east = [
  {
    name = "sai_monitoring"
    inbound_rules = [
      {
        description = "Allow SAI to monitor Panorama" #5 entries
        from_port   = 161
        to_port     = 161
        protocol    = "tcp"
        prefix_list = "sai_monitoring"
        cidr_blocks = null
      },
      {
        description = "Allow SAI to monitor Panorama" #5 entries
        from_port   = 161
        to_port     = 161
        protocol    = "udp"
        prefix_list = "sai_monitoring"
        cidr_blocks = null
      }
    ]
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
    name = "sai_monitoring"
    inbound_rules = [
      {
        description = "Allow SAI to monitor Panorama" #5 entries
        from_port   = 161
        to_port     = 161
        protocol    = "tcp"
        prefix_list = "sai_monitoring"
        cidr_blocks = null
      },
      {
        description = "Allow SAI to monitor Panorama" #5 entries
        from_port   = 161
        to_port     = 161
        protocol    = "udp"
        prefix_list = "sai_monitoring"
        cidr_blocks = null
      }
    ]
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