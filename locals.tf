locals {
  network_shared_prod_account_id = "767398107153"
  aws_role_name                  = "mi-iaac"
  environment                    = "dev"

  # Prefix_list name per region --> list of CIDR from datatf entries
  pl_cidrs_east = {
    "POWERBI"                 = [for e in data.aws_ec2_managed_prefix_list.powerbi_east.entries : e.cidr]
    "sai_monitoring"          = [for e in data.aws_ec2_managed_prefix_list.sai_monitoring_east.entries : e.cidr]
    "NetMRI"                  = [for e in data.aws_ec2_managed_prefix_list.net_mri_east.entries : e.cidr]
    "AWS Ansible Servers"     = [for e in data.aws_ec2_managed_prefix_list.aws_ansible_servers_east.entries : e.cidr]
    "Service-Now MID Servers" = [for e in data.aws_ec2_managed_prefix_list.service_now_mid_servers_east.entries : e.cidr]
    "Network admins"          = [for e in data.aws_ec2_managed_prefix_list.network_admins_east.entries : e.cidr]
    "FireMon Data Collectors" = [for e in data.aws_ec2_managed_prefix_list.firemon_data_collectors_east.entries : e.cidr]
    "Secret Server"           = [for e in data.aws_ec2_managed_prefix_list.secret_server_east.entries : e.cidr]
  }

  pl_cidrs_west = {
    "POWERBI"                 = [for e in data.aws_ec2_managed_prefix_list.powerbi_west.entries : e.cidr]
    "sai_monitoring"          = [for e in data.aws_ec2_managed_prefix_list.sai_monitoring_west.entries : e.cidr]
    "NetMRI"                  = [for e in data.aws_ec2_managed_prefix_list.net_mri_west.entries : e.cidr]
    "AWS Ansible Servers"     = [for e in data.aws_ec2_managed_prefix_list.aws_ansible_servers_west.entries : e.cidr]
    "Service-Now MID Servers" = [for e in data.aws_ec2_managed_prefix_list.service_now_mid_servers_west.entries : e.cidr]
    "Network admins"          = [for e in data.aws_ec2_managed_prefix_list.network_admins_west.entries : e.cidr]
    "FireMon Data Collectors" = [for e in data.aws_ec2_managed_prefix_list.firemon_data_collectors_west.entries : e.cidr]
    "Secret Server"           = [for e in data.aws_ec2_managed_prefix_list.secret_server_west.entries : e.cidr]
  }

  # Expansion based in individual CIDR based rules
  # EAST
  ingress_east_expanded = (
    var.expand_prefix_lists_to_cidrs 
    ? tolist(flatten([
        for r in var.security_group_ingress_east : (
          length(try(r.prefix_list, [])) > 0
          ? flatten([
              for pl_name in r.prefix_list : [
                for cidr in lookup(local.pl_cidrs_east, pl_name, []) : {
                  description     = try(r.description, null)
                  protocol        = r.protocol
                  from_port       = r.from_port
                  to_port         = r.to_port
                  cidr_blocks     = [cidr]
                  security_groups = []
                  prefix_list_ids = []
                }
              ]
            ])
          : length(try(r.cidr_blocks, [])) > 0
          ? [for cidr in r.cidr_blocks : {
              description     = try(r.description, null)
              protocol        = r.protocol
              from_port       = r.from_port
              to_port         = r.to_port
              cidr_blocks     = [cidr]
              security_groups = []
              prefix_list_ids = []
            }]
          : [{
            description     = try(r.description, null)
            protocol        = r.protocol
            from_port       = r.from_port
            to_port         = r.to_port
            cidr_blocks     = []
            security_groups = try(r.security_groups, [])
            prefix_list_ids = try(r.prefix_list_ids, [])
            }]
        )
      ])) 
    : [for r in var.security_group_ingress_east : {
        description     = try(r.description, null)
        protocol        = r.protocol
        from_port       = r.from_port
        to_port         = r.to_port
        cidr_blocks     = try(r.cidr_blocks, [])
        security_groups = try(r.security_groups, [])
        prefix_list_ids = try(r.prefix_list_ids, [])
      }]
  )

  # WEST
  ingress_west_expanded = (
    var.expand_prefix_lists_to_cidrs 
    ? tolist(flatten([
        for r in var.security_group_ingress_west : (
          length(try(r.prefix_list, [])) > 0
          ? flatten([
              for pl_name in r.prefix_list : [
                for cidr in lookup(local.pl_cidrs_west, pl_name, []) : {
                  description     = try(r.description, null)
                  protocol        = r.protocol
                  from_port       = r.from_port
                  to_port         = r.to_port
                  cidr_blocks     = [cidr]
                  security_groups = []
                  prefix_list_ids = []
                }
              ]
            ])
          : length(try(r.cidr_blocks, [])) > 0
          ? [for cidr in r.cidr_blocks : {
              description     = try(r.description, null)
              protocol        = r.protocol
              from_port       = r.from_port
              to_port         = r.to_port
              cidr_blocks     = [cidr]
              security_groups = []
              prefix_list_ids = []
            }]
          : [{
            description     = try(r.description, null)
            protocol        = r.protocol
            from_port       = r.from_port
            to_port         = r.to_port
            cidr_blocks     = []
            security_groups = try(r.security_groups, [])
            prefix_list_ids = try(r.prefix_list_ids, [])
            }]
        )
      ])) 
    : [for r in var.security_group_ingress_west : {
        description     = try(r.description, null)
        protocol        = r.protocol
        from_port       = r.from_port
        to_port         = r.to_port
        cidr_blocks     = try(r.cidr_blocks, [])
        security_groups = try(r.security_groups, [])
        prefix_list_ids = try(r.prefix_list_ids, [])
      }]
  )

  # # # ID maps from data.tf
  # # pl_map_east = {
  # #   powerbi                 = data.aws_ec2_managed_prefix_list.powerbi_east.id
  # #   sai_monitoring          = data.aws_ec2_managed_prefix_list.sai_monitoring_east.id
  # #   net_mri                 = data.aws_ec2_managed_prefix_list.net_mri_east.id
  # #   aws_ansible_servers     = data.aws_ec2_managed_prefix_list.aws_ansible_servers_east.id
  # #   service_now_mid_servers = data.aws_ec2_managed_prefix_list.service_now_mid_servers_east.id
  # #   network_admins          = data.aws_ec2_managed_prefix_list.network_admins_east.id
  # #   firemon_data_collectors = data.aws_ec2_managed_prefix_list.firemon_data_collectors_east.id
  # #   secret_server           = data.aws_ec2_managed_prefix_list.secret_server_east.id
  # # }

  # # pl_map_west = {
  # #   powerbi                 = data.aws_ec2_managed_prefix_list.powerbi_west.id
  # #   sai_monitoring          = data.aws_ec2_managed_prefix_list.sai_monitoring_west.id
  # #   net_mri                 = data.aws_ec2_managed_prefix_list.net_mri_west.id
  # #   aws_ansible_servers     = data.aws_ec2_managed_prefix_list.aws_ansible_servers_west.id
  # #   service_now_mid_servers = data.aws_ec2_managed_prefix_list.service_now_mid_servers_west.id
  # #   network_admins          = data.aws_ec2_managed_prefix_list.network_admins_west.id
  # #   firemon_data_collectors = data.aws_ec2_managed_prefix_list.firemon_data_collectors_west.id
  # #   secret_server           = data.aws_ec2_managed_prefix_list.secret_server_west.id
  # # }

  # # # Replacing prefix_list_names to prefix_list_ids
  # # ingress_east_transformed = [
  # #   {
  # #     name = null
  # #     inbound_rules = [
  # #       for r in var.security_group_ingress_east : {
  # #         description     = try(r.description, null)
  # #         protocol        = r.protocol
  # #         from_port       = r.from_port
  # #         to_port         = r.to_port
  # #         cidr_blocks     = try(r.cidr_blocks, [])
  # #         security_groups = try(r.security_groups, [])
  # #         prefix_list_ids = [
  # #           for pl in try(r.prefix_list, []) :
  # #           coalesce(lookup(local.pl_map_east, pl, null), pl)
  # #         ]
  # #       }
  # #     ]
  # #   }
  # # ]
  # # ingress_west_transformed = [
  # #   {
  # #     name = null
  # #     inbound_rules = [
  # #       for r in var.security_group_ingress_west : {
  # #         description     = try(r.description, null)
  # #         protocol        = r.protocol
  # #         from_port       = r.from_port
  # #         to_port         = r.to_port
  # #         cidr_blocks     = try(r.cidr_blocks, [])
  # #         security_groups = try(r.security_groups, [])
  # #         prefix_list_ids = [
  # #           for pl in try(r.prefix_list, []) :
  # #           coalesce(lookup(local.pl_map_west, pl, null), pl)
  # #         ]
  # #       }
  # #     ]
  # #   }
  # # ]

  # # # Flattening all rules within groups
  # # ingress_east_rules = flatten([for g in local.ingress_east_transformed : g.inbound_rules])
  # # ingress_west_rules = flatten([for g in local.ingress_west_transformed : g.inbound_rules])

  # # ingress_east_expanded = flatten([
  # #   for r in local.ingress_east_rules : (
  # #     length(r.cidr_blocks) > 0 ? [
  # #       for c in r.cidr_blocks : merge(r, { cidr_blocks = [c], prefix_list_ids = [], security_groups = [] })
  # #     ] :
  # #     length(r.prefix_list_ids) > 0 ? [
  # #       for p in r.prefix_list_ids : merge(r, { cidr_blocks = [], prefix_list_ids = [p], security_groups = [] })
  # #     ] :
  # #     length(r.security_groups) > 0 ? [
  # #       for s in r.security_groups : merge(r, { cidr_blocks = [], prefix_list_ids = [], security_groups = [s] })
  # #     ] :
  # #     [r]
  # #   )
  # # ])

  # # ingress_west_expanded = flatten([
  # #   for r in local.ingress_west_rules : (
  # #     length(r.cidr_blocks) > 0 ? [
  # #       for c in r.cidr_blocks : merge(r, { cidr_blocks = [c], prefix_list_ids = [], security_groups = [] })
  # #     ] :
  # #     length(r.prefix_list_ids) > 0 ? [
  # #       for p in r.prefix_list_ids : merge(r, { cidr_blocks = [], prefix_list_ids = [p], security_groups = [] })
  # #     ] :
  # #     length(r.security_groups) > 0 ? [
  # #       for s in r.security_groups : merge(r, { cidr_blocks = [], prefix_list_ids = [], security_groups = [s] })
  # #     ] :
  # #     [r]
  # #   )
  # # ])

  # Chunking strategy
  max_rules_per_sg = 58

  # ingress_east_chunked = [
  #   for idx, chunk in chunklist(local.ingress_east_expanded, local.max_rules_per_sg) : {
  #     name          = format("chunk_%02d", idx)
  #     inbound_rules = chunk
  #   }
  # ]

  # ingress_west_chunked = [
  #   for idx, chunk in chunklist(local.ingress_west_expanded, local.max_rules_per_sg) : {
  #     name          = format("chunk_%02d", idx)
  #     inbound_rules = chunk
  #   }
  # ]



  # # Estimate logic for /rule x /pl.max_entries
  # east_rule_target_counts = [
  #   for r in var.security_group_ingress_east :
  #   length(try(r.prefix_list, [])) > 0 ?
  #     sum([ for pl in r.prefix_list : lookup(local.pl_max_east, pl, 0) ]) :
  #   length(try(r.cidr_blocks, [])) > 0 ?
  #     length(r.cidr_blocks) :
  #   length(try(r.security_groups, [])) > 0 ?
  #     length(r.security_groups) : 1
  # ]

  # west_rule_target_counts = [
  #   for r in var.security_group_ingress_west :
  #   length(try(r.prefix_list, [])) > 0 ?
  #     sum([ for pl in r.prefix_list : lookup(local.pl_max_west, pl, 0) ]) :
  #   length(try(r.cidr_blocks, [])) > 0 ?
  #     length(r.cidr_blocks) :
  #   length(try(r.security_groups, [])) > 0 ?
  #     length(r.security_groups) : 1
  # ]

  # # Total
  # east_estimated_rule_count_if_pl_full = sum(local.east_rule_target_counts)
  # west_estimated_rule_count_if_pl_full = sum(local.west_rule_target_counts)

  # east_estimated_sg_count_if_pl_full = ceil(local.east_estimated_rule_count_if_pl_full / local.max_rules_per_sg)
  # west_estimated_sg_count_if_pl_full = ceil(local.west_estimated_rule_count_if_pl_full / local.max_rules_per_sg)

  ingress_east_for_chunking = var.expand_prefix_lists_to_cidrs ? local.ingress_east_expanded : var.security_group_ingress_east

  ingress_west_for_chunking = var.expand_prefix_lists_to_cidrs ? local.ingress_west_expanded : var.security_group_ingress_west

  ingress_east_chunked = [
    for idx, chunk in chunklist(local.ingress_east_for_chunking, local.max_rules_per_sg) : {
      name          = format("chunk_%02d", idx)
      inbound_rules = chunk
    }
  ]

  ingress_west_chunked = [
    for idx, chunk in chunklist(local.ingress_west_for_chunking, local.max_rules_per_sg) : {
      name          = format("chunk_%02d", idx)
      inbound_rules = chunk
    }
  ]

  # PL MAX Capacity
  pl_max_east = {
    "POWERBI"                 = data.aws_ec2_managed_prefix_list.powerbi_east.max_entries
    "sai_monitoring"          = data.aws_ec2_managed_prefix_list.sai_monitoring_east.max_entries
    "NetMRI"                  = data.aws_ec2_managed_prefix_list.net_mri_east.max_entries
    "AWS Ansible Servers"     = data.aws_ec2_managed_prefix_list.aws_ansible_servers_east.max_entries
    "Service-Now MID Servers" = data.aws_ec2_managed_prefix_list.service_now_mid_servers_east.max_entries
    "Network admins"          = data.aws_ec2_managed_prefix_list.network_admins_east.max_entries
    "FireMon Data Collectors" = data.aws_ec2_managed_prefix_list.firemon_data_collectors_east.max_entries
    "Secret Server"           = data.aws_ec2_managed_prefix_list.secret_server_east.max_entries
  }

  pl_max_west = {
    "POWERBI"                 = data.aws_ec2_managed_prefix_list.powerbi_west.max_entries
    "sai_monitoring"          = data.aws_ec2_managed_prefix_list.sai_monitoring_west.max_entries
    "NetMRI"                  = data.aws_ec2_managed_prefix_list.net_mri_west.max_entries
    "AWS Ansible Servers"     = data.aws_ec2_managed_prefix_list.aws_ansible_servers_west.max_entries
    "Service-Now MID Servers" = data.aws_ec2_managed_prefix_list.service_now_mid_servers_west.max_entries
    "Network admins"          = data.aws_ec2_managed_prefix_list.network_admins_west.max_entries
    "FireMon Data Collectors" = data.aws_ec2_managed_prefix_list.firemon_data_collectors_west.max_entries
    "Secret Server"           = data.aws_ec2_managed_prefix_list.secret_server_west.max_entries
  }

  east_estimated_rule_count_if_pl_full = sum([
    for r in var.security_group_ingress_east :
    length(try(r.prefix_list, [])) > 0 ?
    sum([for pl in r.prefix_list : lookup(local.pl_max_east, pl, 0)]) :
    length(try(r.cidr_blocks, [])) > 0 ?
    length(r.cidr_blocks) :
    length(try(r.security_groups, [])) > 0 ?
    length(r.security_groups) : 1
  ])

  west_estimated_rule_count_if_pl_full = sum([
    for r in var.security_group_ingress_west :
    length(try(r.prefix_list, [])) > 0 ?
    sum([for pl in r.prefix_list : lookup(local.pl_max_west, pl, 0)]) :
    length(try(r.cidr_blocks, [])) > 0 ?
    length(r.cidr_blocks) :
    length(try(r.security_groups, [])) > 0 ?
    length(r.security_groups) : 1
  ])

  # To find estimated SGs if PL is full
  east_estimated_sg_count_if_pl_full = ceil(local.east_estimated_rule_count_if_pl_full / local.max_rules_per_sg)
  west_estimated_sg_count_if_pl_full = ceil(local.west_estimated_rule_count_if_pl_full / local.max_rules_per_sg)
}
