variable "create" { default = true }
variable "subnets" { default = [] }
variable "rules" { default = [ { x = "1" } ] }
variable "on" { default = false }
locals {
  create_vpc = var.create
  len = length(var.subnets)
  subs = local.create_vpc && local.len > 0
  make = local.subs && var.on
  direct = local.create_vpc && var.on
}
resource "aws_cloudwatch_log_group" "subs" { count = local.subs ? 1 : 0 }
resource "aws_cloudwatch_log_group" "make" { count = local.make ? length(var.rules) : 0 }
resource "aws_cloudwatch_log_group" "direct" { count = local.direct ? length(var.rules) : 0 }
resource "aws_cloudwatch_log_group" "len" { count = length(var.rules) }
module "pass_on" {
  source = "../n"
  given  = var.rules
}
