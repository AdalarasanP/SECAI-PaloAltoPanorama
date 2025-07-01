# mi-aws-gns-tfc-non-prod-panorama
mi-aws-gns-tfc-non-prod-panorama
{
      description = "Allow SAI to monitor Panorama" #5 entries
      from_port   = 8
      to_port     = 0
      protocol    = "icmp"
      prefix_list = "sai_monitoring"
      cidr_blocks = null
    }