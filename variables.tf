variable "aws_region_east" {
  description = "AWS region for east Panorama instance"
  type        = string
  default     = "us-east-1"
}

variable "aws_region_west" {
  description = "AWS region for west Panorama instance"
  type        = string
  default     = "us-west-2"
}

variable "vpc_id_east" {
  description = "VPC ID of the east region"
  type        = string
}

variable "vpc_id_west" {
  description = "VPC ID of the west region"
  type        = string
}

variable "subnet_id_east" {
  description = "Subnet ID of the east region"
  type        = string
}

variable "subnet_id_west" {
  description = "Subnet ID of the west region"
  type        = string
}

variable "ami_id_east" {
  description = "AMI ID for the Panorama VM in east region"
  type        = string
}

variable "ami_id_west" {
  description = "AMI ID for the Panorama VM in west region"
  type        = string
}

variable "instance_type" {
  description = "Instance type for the Panorama instances"
  type        = string
  default     = "m5.16xlarge"
}

variable "key_pair_east" {
  description = "Key pair name for the east region"
  type        = string
}

variable "key_pair_west" {
  description = "Key pair name for the west region"
  type        = string
}

variable "panorama_name_east" {
  description = "Name for Panorama instance in east region"
  type        = string
}

variable "panorama_name_west" {
  description = "Name for Panorama instance in west region"
  type        = string
}

variable "ip_address_east" {
  description = "IP address of the Panorama instance in east region"
  type        = string
}

variable "ip_address_west" {
  description = "IP address of the Panorama instance in west region"
  type        = string
}

variable "root_volume_type" {
  description = "Type of volume for root block device"
  type        = string
  default     = "gp2"
}

variable "root_volume_size" {
  description = "The size of the root block device"
  type        = number
  default     = 600
}

variable "create_managed_sg" {
  description = "Whether Panorama module should create and manage its own SGs (if true) or use external SG IDs provided"
  type        = bool
  default     = false
}

variable "expand_prefix_lists_to_cidrs" {
  description = "if True then expands pl to individual CIDR rules which may create multiple SGs"
  type        = bool
  default     = false
}

variable "location_east" {
  description = "Location label for East region"
  type        = string
}

variable "location_west" {
  description = "Location label for West region"
  type        = string
}

variable "security_group_ingress_east" {
  description = "Security group ingress rules"
  type = list(object({
    protocol        = string
    from_port       = number
    to_port         = number
    cidr_blocks     = optional(list(string), [])
    prefix_list     = optional(list(string), [])
    security_groups = optional(list(string), [])
    description     = optional(string)
  }))
}

variable "security_group_ingress_west" {
  description = "Security group ingress rules"
  type = list(object({
    protocol        = string
    from_port       = number
    to_port         = number
    cidr_blocks     = optional(list(string), [])
    prefix_list     = optional(list(string), [])
    security_groups = optional(list(string), [])
    description     = optional(string)
  }))
}

variable "environment" {
  type        = string
  description = "The environment that the resource exists in."

  validation {
    condition     = var.environment == "prod" || var.environment == "dev" || var.environment == "stg" || var.environment == "prodpci" || var.environment == "test" || var.environment == "prod" || var.environment == "perf"
    error_message = "The environment tag is invalid. It must be one of the following: 'prod', 'prodpci', 'stg', 'test', 'dev', or 'perf'"
  }
}

variable "nonGamiEc2" {
  type        = string
  description = "The tag for GAMI"
}

variable "dud" {
  type        = string
  description = "The billing DUD used for chargeback."

  validation {
    condition     = can(regex("^[0-9]{11}$", "${var.dud}"))
    error_message = "The DUD tag is invalid. The DUD is a billing code with 11 numerical digits"
  }
}

variable "department" {
  description = "The Department or Team"
  type        = string
  default     = ""
}

variable "project" {
  type        = string
  description = "The project this resource is associated with."
}

variable "cloudservice" {
  type        = string
  description = "The cloud service tag, which details tier 0 status."
  default     = "no_tier0_ec2"
}

variable "owner" {
  type        = string
  description = "The owner of the resource."
}

variable "createdby" {
  type        = string
  description = "Who created this resource."
}

variable "domain" {
  description = "The Domain of the team"
  type        = string
  default     = ""
}

variable "accenture_ru" {
  type        = string
  description = "Whether or not Accenture L2 is responsible for this resource."
  default     = "n"

  validation {
    condition     = var.accenture_ru == "y" || var.accenture_ru == "n"
    error_message = "The accenture_ru tag is invalid. It should be one of the following: 'y' or 'n'"
  }
}