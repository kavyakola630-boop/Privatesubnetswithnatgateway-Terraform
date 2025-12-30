locals {
  pr_subnets_value = length(var.network_info.prsub_info[0].subnetazs)
}