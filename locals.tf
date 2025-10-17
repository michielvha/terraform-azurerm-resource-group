locals {
  env_short = {
    acceptance    = "acc"
    development   = "dev"
    integration   = "int"
    production    = "prd"
  }
  region_short = {
    "northeurope" = "ne"
    "westeurope"  = "we"
  }

  resource_group_name = "${var.project}${local.region_short[var.location]}-${local.env_short[var.environment]}-rg"
  aad_group_id_map    = { for idx, val in data.azuread_group.aad_groups : val.display_name => val.id... }
}
