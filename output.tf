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