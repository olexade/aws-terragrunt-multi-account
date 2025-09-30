terraform {
  source = "${get_parent_terragrunt_dir()}/modules//vpc"
}

include "root" {
  path = find_in_parent_folders("root.hcl")
}

locals {
  region_vars = read_terragrunt_config(find_in_parent_folders("region.hcl"))
  tags = merge(
    local.region_vars.locals.tags,
    {repo_path = "${get_path_from_repo_root()}"}
  )
}

inputs = {
  vpc_cidr       = "10.79.58.224/27"
  public_subnets = ["10.79.58.224/27"]
  tgw_id         = "tgw-037ba0d9a60746662"
  tags           = local.tags
}
