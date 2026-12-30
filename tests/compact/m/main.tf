variable "a" { default = false }
variable "b" { default = true }
variable "n" { default = "q" }
data "aws_iam_policy_document" "plain" {
  statement {
    actions = compact([var.b ? "logs:CreateLogGroup" : "", "logs:CreateLogStream"])
    resources = ["*"]
  }
}
data "aws_iam_policy_document" "lit" {
  statement {
    actions = compact(["logs:CreateLogGroup", "", "logs:CreateLogStream"])
    resources = ["*"]
  }
}
data "aws_iam_policy_document" "cmp" {
  statement {
    actions = compact([var.n != "" ? "logs:CreateLogGroup" : "", "logs:CreateLogStream"])
    resources = ["*"]
  }
}
data "aws_iam_policy_document" "two" {
  statement {
    actions = compact([var.b && var.b ? "logs:CreateLogGroup" : ""])
    resources = ["*"]
  }
}
data "aws_iam_policy_document" "conc" {
  statement {
    actions = concat([var.b ? "logs:CreateLogGroup" : ""], ["logs:CreateLogStream"])
    resources = ["*"]
  }
}
data "aws_iam_policy_document" "dist" {
  statement {
    actions = distinct([var.b ? "logs:CreateLogGroup" : "logs:x", "logs:CreateLogStream"])
    resources = ["*"]
  }
}
