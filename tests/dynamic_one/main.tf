# With several dynamic blocks, checkov writes the only element of a one-element for_each into
# every attribute of a content block that never reads the iterator.
variable "on" { default = true }

resource "aws_lambda_function" "single" {
  dynamic "tracing_config" {
    for_each = var.on ? [true] : []
    content { mode = "Active" }
  }
}

resource "aws_lambda_function" "literal" {
  dynamic "tracing_config" {
    for_each = [true]
    content { mode = "Active" }
  }
  dynamic "vpc_config" {
    for_each = [true]
    content { subnet_ids = [] }
  }
}

resource "aws_lambda_function" "reads" {
  dynamic "tracing_config" {
    for_each = var.on ? ["Active"] : []
    content { mode = tracing_config.value }
  }
  dynamic "vpc_config" {
    for_each = [true]
    content { subnet_ids = [] }
  }
}

resource "aws_lambda_function" "word" {
  dynamic "tracing_config" {
    for_each = ["Active"]
    content { mode = "other" }
  }
  dynamic "vpc_config" {
    for_each = [true, true]
    content { subnet_ids = [] }
  }
}
