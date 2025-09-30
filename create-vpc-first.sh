#!/bin/bash

# Define the list of items with Account ID and CIDR
entries=(
  "EPMC-ACM-MTH31 611213634666"
  "EPMC-ACM-MTH32 126623035164"
  "EPMC-ACM-MTH33 746120363413"
  "EPMC-ACM-MTH34 751017185718"
  "EPMC-ACM-MTH35 877044078294"
  "EPMC-ACM-MTH36 203574834045"
  "EPMC-ACM-MTH37 600748199472"
  "EPMC-ACM-MTH38 212901747889"
  "EPMC-ACM-MTH39 455037550024"
  "EPMC-ACM-MTH40 616145793211"
  "EPMC-ACM-MTH41 070430918159"
  "EPMC-ACM-MTH42 279843291087"
  "EPMC-ACM-MTH43 882559310285"
  "EPMC-ACM-MTH44 401509029795"
  "EPMC-ACM-MTH45 237509402970"
  "EPMC-ACM-MTH46 296297841391"
  "EPMC-ACM-MTH47 617853335441"
  "EPMC-ACM-MTH48 471511830774"
  "EPMC-ACM-MTH49 529138842010"
  "EPMC-ACM-MTH50 319237336184"
  "EPMC-ACM-MTH51 454374565082"
  "EPMC-ACM-MTH52 751530150195"
  "EPMC-ACM-MTH53 578624772992"
  "EPMC-ACM-MTH54 845488705747"
  "EPMC-ACM-MTH55 009614212923"
  "EPMC-ACM-MTH56 511138097787"
  "EPMC-ACM-MTH57 155090738964"
  "EPMC-ACM-MTH58 029730857839"
  "EPMC-ACM-MTH59 190139433158"
  "EPMC-ACM-MTH60 970271754158"
)

# Initialize counter for folder numbering
counter=31

# Iterate through the list and create folders/files
for entry in "${entries[@]}"; do
  # Extract Account ID and CIDR from the entry
  account_id=$(echo "$entry" | awk '{print $2}')
  cidr=$(echo "$entry" | awk '{print $2}')
  
  # Format folder name (e.g., 01_297413951927)
  folder_name=$(printf "%02d_%s" $counter $account_id)
  
  # Create the folder
  mkdir -p "$folder_name/eu-central-1/1_vpc"
  
  # Define the content for the file
  file_content=$(cat <<EOF
terraform {
  source = "\${get_parent_terragrunt_dir()}/modules//vpc"
}

include "root" {
  path = find_in_parent_folders("root.hcl")
}

locals {
  region_vars = read_terragrunt_config(find_in_parent_folders("region.hcl"))
  tags = merge(
    local.region_vars.locals.tags,
    {repo_path = "\${get_path_from_repo_root()}"}
  )
}

inputs = {
  vpc_cidr       = "$cidr"
  public_subnets = ["$cidr"]
  tgw_id         = "tgw-037ba0d9a60746662"
  tags           = local.tags
}
EOF
)

  # Create the file `terragrunt.hcl` inside the folder
  echo "$file_content" > "$folder_name/eu-central-1/1_vpc/terragrunt.hcl"

  file_content=$(cat <<EOF
locals {
  account_name   = "EPMC-ACM-MTH$counter"
  aws_account_id = "$account_id"
}
EOF
)  

  # Create the file `account.hcl` inside the folder
  echo "$file_content" > "$folder_name/account.hcl"

  file_content=$(cat <<EOF
locals {
  environment = "mth"
}
EOF
)

  echo "$file_content" > "$folder_name/eu-central-1/env.hcl"

  file_content=$(cat <<EOF
locals {
  aws_region = "eu-central-1"
  tags      = {
    terraform = "true"
    repo      = "https://eu.git.epam.com/epmc-acm/mth/ai-marathon-aws-network"
    env       = "mth"
    region    = "eu-central-1"
    Project   = "ai-marathon"
  }
}
EOF
)

  echo "$file_content" > "$folder_name/eu-central-1/region.hcl"

  # Increment the counter
  counter=$((counter + 1))
done

