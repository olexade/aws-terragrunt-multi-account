#module "vpc" {
#  source = "terraform-aws-modules/vpc/aws"
#  version = "6.0.1"
#
#  name = var.project_name.id
#  cidr = var.vpc_cidr
#
##  create_igw = false
#
#  azs            = var.availability_zones
#  public_subnets = var.public_subnets
#
#  map_public_ip_on_launch = var.auto_assign_public_ip
#
#  default_network_acl_ingress = var.default_nacl_ingress
#  default_network_acl_egress  = var.default_nacl_egress
#
#  tags = merge(var.tags, {
#    Project = var.project_name.tag
#  })
#
#  public_subnet_tags = {
#    "kubernetes.io/role/elb" = 1
#  }
#}
#
#resource "aws_ec2_transit_gateway_vpc_attachment" "this" {
##  for_each = toset(var.public_subnets)
#
#  transit_gateway_id = var.tgw_id
#  vpc_id             = module.vpc.vpc_id
#  subnet_ids         = module.vpc.public_subnets
##  tags = merge(var.tags, { Name = each.key })
#  tags = var.tags
#}
#
#resource "aws_route" "transit_gateway_route" {
#  for_each       = var.transit_gateway_routes
#  route_table_id = module.vpc.public_route_table_ids[0]
#
#  destination_cidr_block = each.value
#  transit_gateway_id     = var.tgw_id
#
#  timeouts {
#    create = "2m"
#  }
#}
#
#resource "aws_security_group" "ai_mth_default" {
#  name        = "${var.project_name.id}-default"
#  description = "Allow internal AI Marathon CIDRs"
#  vpc_id      = module.vpc.vpc_id
#
#  ingress {
#    description = "Allow all traffic from AI Marathon internal ranges"
#    from_port   = 0
#    to_port     = 0
#    protocol    = "-1"
#    cidr_blocks = var.sg_ingress_cidrs
#  }
#
#  egress {
#    from_port   = 0
#    to_port     = 0
#    protocol    = "-1"
#    cidr_blocks = var.sg_egress_cidrs
#  }
#
#  tags = {
#    Name    = "${var.project_name.id}-default"
#    Project = var.project_name.tag
#  }
#}
#