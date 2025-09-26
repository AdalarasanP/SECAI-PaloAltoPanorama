output "east_expanded_rule_count" {
  value = var.expand_prefix_lists_to_cidrs ? length(local.ingress_east_expanded) : null
}

output "west_expanded_rule_count" {
  value = var.expand_prefix_lists_to_cidrs ? length(local.ingress_west_expanded) : null
}

output "east_pl_max_entries" {
  value = local.pl_max_east
}

output "west_pl_max_entries" {
  value = local.pl_max_west
}

output "east_estimated_rule_count_if_pl_full" {
  value = local.east_estimated_rule_count_if_pl_full
}

output "west_estimated_rule_count_if_pl_full" {
  value = local.west_estimated_rule_count_if_pl_full
}


output "east_estimated_sg_count_if_pl_full" {
  value = local.east_estimated_sg_count_if_pl_full
}

output "west_estimated_sg_count_if_pl_full" {
  value = local.west_estimated_sg_count_if_pl_full
}

output "east_chunk_names" {
  value = [for c in local.ingress_east_chunks : c.name]
}

output "east_chunk_sizes" {
  value = [for c in local.ingress_east_chunks : length(c.inbound_rules)]
}

output "east_sg_modules" {
  value = keys(module.panorama_sg_east)
}

output "west_chunk_names" {
  value = [for c in local.ingress_west_chunks : c.name]
}

output "west_chunk_sizes" {
  value = [for c in local.ingress_west_chunks : length(c.inbound_rules)]
}

output "west_sg_modules" {
  value = keys(module.panorama_sg_west)
}

output "east_attached_sg_ids" {
  value = local.panorama_sg_ids_east
}

output "west_attached_sg_ids" {
  value = local.panorama_sg_ids_west
}