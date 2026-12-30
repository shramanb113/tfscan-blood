variable "given" { default = [] }
resource "aws_cloudwatch_log_group" "passed" { count = length(var.given) }
