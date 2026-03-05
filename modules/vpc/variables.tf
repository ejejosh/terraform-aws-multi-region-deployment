# VPC CIDR blocks and its public subnet variables

variable "cidr_block" {
  description = "CIDR block for the VPC."
  type        = string
}

variable "subnet_cidr_block" {
  description = "CIDR block for the public subnet."
  type        = string
}
