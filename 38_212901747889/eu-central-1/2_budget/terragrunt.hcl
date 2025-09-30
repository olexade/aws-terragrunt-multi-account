terraform {
  source = "${get_parent_terragrunt_dir()}/modules//budget"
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
  tags = local.tags
}
