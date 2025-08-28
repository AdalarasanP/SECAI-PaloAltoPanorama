module "panorama_sg_east" {
  source  = "app.terraform.io/marriott/terraform-aws-gn-base-modules/aws//modules/terraform-aws-security-group"
  version = "1.0.24"

  providers = {
    aws = aws.east
  }

  vpc_id        = var.vpc_id_east
  ingress_rules = local.ingress_east_chunked

}

module "panorama_sg_west" {
  source  = "app.terraform.io/marriott/terraform-aws-gn-base-modules/aws//modules/terraform-aws-security-group"
  version = "1.0.24"

  providers = {
    aws = aws.west
  }

  vpc_id        = var.vpc_id_west
  ingress_rules = local.ingress_west_chunked
}

###############################################################################
module "panorama_east" {
  source  = "app.terraform.io/marriott/terraform-aws-gn-nsee-appliances/aws//modules/terraform-aws-gn-panorama"
  version = "1.0.9"

  providers = {
    aws = aws.east
  }

  name                    = var.panorama_name_east
  instance_type           = var.instance_type
  ami_id                  = var.ami_id_east
  vpc_id                  = var.vpc_id_east
  key_name                = var.key_pair_east
  root_volume_size        = var.root_volume_size

  enis = [
    {
      subnet_id         = var.subnet_id_east
      source_dest_check = false
      associate_eip     = false
      private_ips       = [var.ip_address_east]
      security_groups   = flatten([module.panorama_sg_east.security_group_ids])
    }
  ]
  environment  = var.environment
  dud          = var.dud
  department   = var.department
  project      = var.project
  location     = var.location_east
  cloudservice = var.cloudservice
  owner        = var.owner
  createdby    = var.createdby
  domain       = var.domain
  accenture_ru = var.accenture_ru
  nonGamiEc2   = var.nonGamiEc2
}

module "panorama_west" {
  source  = "app.terraform.io/marriott/terraform-aws-gn-nsee-appliances/aws//modules/terraform-aws-gn-panorama"
  version = "1.0.9"

  providers = {
    aws = aws.west
  }

  name                    = var.panorama_name_west
  instance_type           = var.instance_type
  ami_id                  = var.ami_id_west
  vpc_id                  = var.vpc_id_west
  key_name                = var.key_pair_west
  root_volume_size        = var.root_volume_size

  enis = [
    {
      subnet_id         = var.subnet_id_west
      source_dest_check = false
      associate_eip     = false
      private_ips       = [var.ip_address_west]
      security_groups   = flatten([module.panorama_sg_west.security_group_ids])
    }
  ]
  environment  = var.environment
  dud          = var.dud
  department   = var.department
  project      = var.project
  location     = var.location_west
  cloudservice = var.cloudservice
  owner        = var.owner
  createdby    = var.createdby
  domain       = var.domain
  accenture_ru = var.accenture_ru
  nonGamiEc2   = var.nonGamiEc2
}