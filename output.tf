output "east_expanded_rule_count" {
    value = length(local.ingress_east_expanded)
}

output "west_expanded_rule_count" {
    value = length(local.ingress_west_expanded)
}