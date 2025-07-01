provider "aws" {
  region = var.aws_region_east
  alias  = "east"

  default_tags {
    tags = merge(
      {
        dud          = "52529967360"
        department   = "NetDevOps-SRE"
        managedby    = "Terraform"
        environment  = "prod"
        location     = "aws-us-east-1" #var.aws_region_primary
        accenture_ru = "n"
        owner        = "Matthew Barczak"
        createdby    = "vgaiy855"
        project      = "Panorama VM Deployment"
        domain       = "Network"
    })


  }
  assume_role {
    role_arn = "arn:aws:iam::${local.network_shared_prod_account_id}:role/${local.aws_role_name}"

  }
}

provider "aws" {
  region = var.aws_region_west
  alias  = "west"

  default_tags {
    tags = merge(
      {
        dud          = "52529967360"
        department   = "NetDevOps-SRE"
        managedby    = "Terraform"
        environment  = "prod"
        location     = "aws-us-west-2" #var.aws_region_primary
        accenture_ru = "n"
        owner        = "Matthew Barczak"
        createdby    = "vgaiy855"
        project      = "Panorama VM Deployment"
        domain       = "Network"
        linage       = "MCNC"
        nonGamiEc2   = "allow"
    })
  }
  assume_role {
    role_arn = "arn:aws:iam::${local.network_shared_prod_account_id}:role/${local.aws_role_name}"

  }
}
