locals {
  target_account_id              = "REPLACE_ME_AWS_ACCOUNT_ID"
  deploy_role_name               = "REPLACE_ME_IAM_ROLE_NAME"
  environment                    = "dev"

  #   Limit SG under AWS 60 (rule limit)
  max_rules_per_sg = 58

  panorama_sg_ids_east = compact(flatten([
    for m in values(module.panorama_sg_east) : (
      can(m.security_group_ids) ? values(m.security_group_ids) :
      can(m.security_group_id)  ? [m.security_group_id] :
      can(m.ids)                ? m.ids :
      []
    )
  ]))

  panorama_sg_ids_west = compact(flatten([
    for m in values(module.panorama_sg_west) : (
      can(m.security_group_ids) ? values(m.security_group_ids) :
      can(m.security_group_id)  ? [m.security_group_id] :
      can(m.ids)                ? m.ids :
      []
    )
  ]))

  # Prefix_list name per region --> list of CIDR from datatf entries
  pl_cidrs_east = {
    "REPLACE_ME_PL_POWERBI"       = [for e in data.aws_ec2_managed_prefix_list.powerbi_east.entries : e.cidr]
    "REPLACE_ME_PL_MONITORING"    = [for e in data.aws_ec2_managed_prefix_list.sai_monitoring_east.entries : e.cidr]
    "REPLACE_ME_PL_NETMGMT"       = [for e in data.aws_ec2_managed_prefix_list.net_mri_east.entries : e.cidr]
    "REPLACE_ME_PL_AUTOMATION"    = [for e in data.aws_ec2_managed_prefix_list.aws_ansible_servers_east.entries : e.cidr]
    "REPLACE_ME_PL_MID_SERVERS"   = [for e in data.aws_ec2_managed_prefix_list.service_now_mid_servers_east.entries : e.cidr]
    "REPLACE_ME_PL_ADMINS"        = [for e in data.aws_ec2_managed_prefix_list.network_admins_east.entries : e.cidr]
    "REPLACE_ME_PL_COLLECTORS"    = [for e in data.aws_ec2_managed_prefix_list.firemon_data_collectors_east.entries : e.cidr]
    "REPLACE_ME_PL_SECRET_ACCESS" = [for e in data.aws_ec2_managed_prefix_list.secret_server_east.entries : e.cidr]
  }

  pl_cidrs_west = {
    "REPLACE_ME_PL_POWERBI"       = [for e in data.aws_ec2_managed_prefix_list.powerbi_west.entries : e.cidr]
    "REPLACE_ME_PL_MONITORING"    = [for e in data.aws_ec2_managed_prefix_list.sai_monitoring_west.entries : e.cidr]
    "REPLACE_ME_PL_NETMGMT"       = [for e in data.aws_ec2_managed_prefix_list.net_mri_west.entries : e.cidr]
    "REPLACE_ME_PL_AUTOMATION"    = [for e in data.aws_ec2_managed_prefix_list.aws_ansible_servers_west.entries : e.cidr]
    "REPLACE_ME_PL_MID_SERVERS"   = [for e in data.aws_ec2_managed_prefix_list.service_now_mid_servers_west.entries : e.cidr]
    "REPLACE_ME_PL_ADMINS"        = [for e in data.aws_ec2_managed_prefix_list.network_admins_west.entries : e.cidr]
    "REPLACE_ME_PL_COLLECTORS"    = [for e in data.aws_ec2_managed_prefix_list.firemon_data_collectors_west.entries : e.cidr]
    "REPLACE_ME_PL_SECRET_ACCESS" = [for e in data.aws_ec2_managed_prefix_list.secret_server_west.entries : e.cidr]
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
                  source_pl       = pl_name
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
              source_pl       = "non_pl"
            }]
          : [{
            description     = try(r.description, null)
            protocol        = r.protocol
            from_port       = r.from_port
            to_port         = r.to_port
            cidr_blocks     = []
            security_groups = try(r.security_groups, [])
            prefix_list_ids = try(r.prefix_list_ids, [])
            source_pl       = "non_pl"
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
        source_pl       = length(try(r.prefix_list, [])) > 0 ? r.prefix_list[0] : "non_pl"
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
                  source_pl       = pl_name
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
              source_pl       = "non_pl"
            }]
          : [{
            description     = try(r.description, null)
            protocol        = r.protocol
            from_port       = r.from_port
            to_port         = r.to_port
            cidr_blocks     = []
            security_groups = try(r.security_groups, [])
            prefix_list_ids = try(r.prefix_list_ids, [])
            source_pl       = "non_pl"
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
        source_pl       = length(try(r.prefix_list, [])) > 0 ? r.prefix_list[0] : "non_pl"
      }]
  )

  # PL No splitting across SG EAST
  groups_east_by_pl = {
    for key in distinct([for r in local.ingress_east_expanded : coalesce(r.source_pl, "non_pl")]) :
    key => [for r in local.ingress_east_expanded : r if coalesce(r.source_pl, "non_pl") == key]
  }

  groups_east_splitted = {
    for key, rules in local.groups_east_by_pl :
    key => (
      length(rules) > local.max_rules_per_sg
      ? [for idx, chunk in chunklist(rules, local.max_rules_per_sg) : {
          name  = format("%s_%02d", key, idx)
          rules = chunk
          size  = length(chunk)
        }]
      : [{
          name  = key
          rules = rules
          size  = length(rules)
        }] 
    )
  }

  east_parts_sorted = flatten([for _, parts in local.groups_east_splitted : parts])

  east_part_chunk_index = [
    for i, _ in local.east_parts_sorted :
    floor(
      (
        sum([for j in range(i + 1) : local.east_parts_sorted[j].size]) - 1
      ) / local.max_rules_per_sg
    )
  ]

  east_chunks_map = {
    for ch in distinct(local.east_part_chunk_index) :
    ch => flatten([
      for idx, part in local.east_parts_sorted :
      part.rules if local.east_part_chunk_index[idx] == ch
    ])
  }

  ingress_east_chunks = [
    for ch in sort(keys(local.east_chunks_map)) : {
      name          = format("chunk_%02d", ch)
      inbound_rules = local.east_chunks_map[ch]
    }
  ]

  # PL No splitting across SG West
  groups_west_by_pl = {
    for key in distinct([for r in local.ingress_west_expanded : coalesce(r.source_pl, "non_pl")]) :
    key => [for r in local.ingress_west_expanded : r if coalesce(r.source_pl, "non_pl") == key]
  }

  groups_west_splitted = {
    for key, rules in local.groups_west_by_pl :
    key => (
      length(rules) > local.max_rules_per_sg
      ? [for idx, chunk in chunklist(rules, local.max_rules_per_sg) : {
          name  = format("%s_%02d", key, idx)
          rules = chunk
          size  = length(chunk)
        }]
      : [{
          name  = key
          rules = rules
          size  = length(rules)
        }] 
    )
  }

  west_parts_sorted = flatten([for _, parts in local.groups_west_splitted : parts])

  west_part_chunk_index = [
    for i, _ in local.west_parts_sorted :
    floor(
      (
        sum([for j in range(i + 1) : local.west_parts_sorted[j].size]) - 1
      ) / local.max_rules_per_sg
    )
  ]

  west_chunks_map = {
    for ch in distinct(local.west_part_chunk_index) :
    ch => flatten([
      for idx, part in local.west_parts_sorted :
      part.rules if local.west_part_chunk_index[idx] == ch
    ])
  }

  ingress_west_chunks = [
    for ch in sort(keys(local.west_chunks_map)) : {
      name          = format("chunk_%02d", ch)
      inbound_rules = local.west_chunks_map[ch]
    }
  ]

  # PL MAX Capacity
  pl_max_east = {
    "REPLACE_ME_PL_POWERBI"       = data.aws_ec2_managed_prefix_list.powerbi_east.max_entries
    "REPLACE_ME_PL_MONITORING"    = data.aws_ec2_managed_prefix_list.sai_monitoring_east.max_entries
    "REPLACE_ME_PL_NETMGMT"       = data.aws_ec2_managed_prefix_list.net_mri_east.max_entries
    "REPLACE_ME_PL_AUTOMATION"    = data.aws_ec2_managed_prefix_list.aws_ansible_servers_east.max_entries
    "REPLACE_ME_PL_MID_SERVERS"   = data.aws_ec2_managed_prefix_list.service_now_mid_servers_east.max_entries
    "REPLACE_ME_PL_ADMINS"        = data.aws_ec2_managed_prefix_list.network_admins_east.max_entries
    "REPLACE_ME_PL_COLLECTORS"    = data.aws_ec2_managed_prefix_list.firemon_data_collectors_east.max_entries
    "REPLACE_ME_PL_SECRET_ACCESS" = data.aws_ec2_managed_prefix_list.secret_server_east.max_entries
  }

  pl_max_west = {
    "REPLACE_ME_PL_POWERBI"       = data.aws_ec2_managed_prefix_list.powerbi_west.max_entries
    "REPLACE_ME_PL_MONITORING"    = data.aws_ec2_managed_prefix_list.sai_monitoring_west.max_entries
    "REPLACE_ME_PL_NETMGMT"       = data.aws_ec2_managed_prefix_list.net_mri_west.max_entries
    "REPLACE_ME_PL_AUTOMATION"    = data.aws_ec2_managed_prefix_list.aws_ansible_servers_west.max_entries
    "REPLACE_ME_PL_MID_SERVERS"   = data.aws_ec2_managed_prefix_list.service_now_mid_servers_west.max_entries
    "REPLACE_ME_PL_ADMINS"        = data.aws_ec2_managed_prefix_list.network_admins_west.max_entries
    "REPLACE_ME_PL_COLLECTORS"    = data.aws_ec2_managed_prefix_list.firemon_data_collectors_west.max_entries
    "REPLACE_ME_PL_SECRET_ACCESS" = data.aws_ec2_managed_prefix_list.secret_server_west.max_entries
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
