# `&&`/`||` over variables and locals in a `count`: checkov substitutes one reference at a
# time, and the first one (by declaration order, defaults before module arguments) decides.
variable "create" { default = true }
variable "other" { default = true }
variable "nope" { default = false }
variable "kind" { default = "cw" }

locals {
  l_and   = var.create && var.other
  l_nand  = var.nope && var.create
  l_or    = var.create || var.nope
  l_two   = local.l_and && var.other
  l_three = local.l_and && var.kind != "s3" && var.other
}

resource "aws_cloudwatch_log_group" "l_and" { count = local.l_and ? 1 : 0 }
resource "aws_cloudwatch_log_group" "l_nand" { count = local.l_nand ? 1 : 0 }
resource "aws_cloudwatch_log_group" "l_or" { count = local.l_or ? 1 : 0 }
resource "aws_cloudwatch_log_group" "l_two" { count = local.l_two ? 1 : 0 }
resource "aws_cloudwatch_log_group" "l_three" { count = local.l_three ? 1 : 0 }
resource "aws_cloudwatch_log_group" "d_and" { count = var.create && var.other ? 1 : 0 }
resource "aws_cloudwatch_log_group" "d_nand" { count = var.nope && var.create ? 1 : 0 }
resource "aws_cloudwatch_log_group" "d_or" { count = var.create || var.nope ? 1 : 0 }

variable "layer" { default = false }
variable "role" { default = true }

locals {
  l_not = var.create && var.other && !var.layer && var.role
  l_any = var.layer || var.nope || var.create
}

resource "aws_cloudwatch_log_group" "l_not" { count = local.l_not ? 1 : 0 }
resource "aws_cloudwatch_log_group" "l_any" { count = local.l_any ? 1 : 0 }
resource "aws_cloudwatch_log_group" "d_not" { count = local.l_nand && !var.layer ? 1 : 0 }


locals {
  managed = var.kind != "s3"
  l_after = var.create && var.other && local.managed
}

resource "aws_cloudwatch_log_group" "l_after" { count = local.l_after ? 1 : 0 }
