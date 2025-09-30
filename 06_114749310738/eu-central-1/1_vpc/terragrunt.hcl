terraform {
  source = "${get_parent_terragrunt_dir()}/modules//vpc"
}

include "root" {
  path = find_in_parent_folders("root.hcl")
}

inputs = {
  vpc_cidr       = "10.79.44.160/27"
  public_subnets = ["10.79.44.160/27"]
  tgw_id         = "tgw-037ba0d9a60746662"
}
