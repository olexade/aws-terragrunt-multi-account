terraform {
  source = "${get_parent_terragrunt_dir()}/modules//budget"
}

include "root" {
  path = find_in_parent_folders("root.hcl")
}

inputs = {
  tags = {
    Project = "ai-marathon"
  }
}
