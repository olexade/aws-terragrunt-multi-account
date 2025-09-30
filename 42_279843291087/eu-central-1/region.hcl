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
