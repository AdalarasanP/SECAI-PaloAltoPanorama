provider "aws" {
  region = var.aws_region_east
  alias  = "east"

  default_tags {
    tags = merge(
      {
        dud          = "REPLACE_ME_DUD"
        department   = "REPLACE_ME_DEPARTMENT"
        managedby    = "Terraform"
        environment  = "dev"
        location     = "aws-us-east-1" #var.aws_region_primary
        accenture_ru = "n"
        owner        = "REPLACE_ME_OWNER"
        createdby    = "REPLACE_ME_CREATED_BY"
        project      = "REPLACE_ME_PROJECT"
        domain       = "REPLACE_ME_DOMAIN"
    })

  }
  assume_role {
    role_arn = "arn:aws:iam::${local.target_account_id}:role/${local.deploy_role_name}"

  }
}

provider "aws" {
  region = var.aws_region_west
  alias  = "west"

  default_tags {
    tags = merge(
      {
        dud          = "REPLACE_ME_DUD"
        department   = "REPLACE_ME_DEPARTMENT"
        managedby    = "Terraform"
        environment  = "dev"
        location     = "aws-us-west-2" #var.aws_region_primary
        accenture_ru = "n"
        owner        = "REPLACE_ME_OWNER"
        createdby    = "REPLACE_ME_CREATED_BY"
        project      = "REPLACE_ME_PROJECT"
        domain       = "REPLACE_ME_DOMAIN"
        linage       = "REPLACE_ME_LINEAGE"
        nonGamiEc2   = "allow"
    })
  }
  assume_role {
    role_arn = "arn:aws:iam::${local.target_account_id}:role/${local.deploy_role_name}"

  }
}
