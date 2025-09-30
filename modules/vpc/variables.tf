variable "project_name" {
  description = "Project name and additional label for tagging"
  type        = map(string)
  default = {
    tag = "AI-Marathon"
    id  = "ai-marathon"
  }
}

variable "aws_region" {
  description = "AWS region"
  type        = string
  default     = "eu-central-1"
}

variable "vpc_cidr" {
  description = "CIDR block for the VPC"
  type        = string
}

variable "availability_zones" {
  description = "List of availability zones"
  type        = list(string)
  default     = ["eu-central-1a"]
}

variable "auto_assign_public_ip" {
  type    = bool
  default = false
}

variable "transit_gateway_routes" {
  description = "Transit gateway routes"
  type        = set(string)
  default     = ["10.0.0.0/8", "100.64.0.0/16"]
}

variable "public_subnets" {
  description = "List of public subnet CIDR blocks"
  type        = list(string)
}

variable "tgw_id" {
  description = "Transit Gateway ID to attach the VPC to"
  type        = string
  default     = "tgw-037ba0d9a60746662"
}

variable "default_nacl_ingress" {
  type    = list(map(string))
  default = []
}

variable "default_nacl_egress" {
  type    = list(map(string))
  default = []
}

variable "sg_ingress_cidrs" {
  description = "CIDRs allowed for ingress traffic"
  type        = list(string)
  default     = ["10.0.0.0/8", "100.64.0.0/16"]
}

variable "sg_egress_cidrs" {
  description = "CIDRs allowed for egress traffic"
  type        = list(string)
  default     = ["0.0.0.0/0"]
}

variable "public_subnet_tags" {
  description = "Additional tags for the public subnets"
  type        = map(string)
  default     = {}
}

variable "tags" {
  description = "Key and value pair that will be added as tag"
  type        = map(string)
  default     = {}
}
