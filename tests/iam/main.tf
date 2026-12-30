variable "unset" {}
variable "yes" {
  default = true
}

resource "aws_iam_policy" "c1" {
  policy = jsonencode({"Version": "2012-10-17", "Statement": [{"Effect": "Allow", "Action": ["*"], "Resource": "*"}]})
}

resource "aws_iam_policy" "c2" {
  policy = jsonencode({"Version": "2012-10-17", "Statement": [{"Effect": "Allow", "Action": ["s3:*"], "Resource": "*"}]})
}

resource "aws_iam_policy" "c3" {
  policy = jsonencode({"Version": "2012-10-17", "Statement": [{"Effect": "Allow", "Action": ["s3:GetObject"], "Resource": "*"}]})
}

resource "aws_iam_policy" "c4" {
  policy = jsonencode({"Version": "2012-10-17", "Statement": [{"Effect": "Allow", "Action": ["s3:getobject"], "Resource": "*"}]})
}

resource "aws_iam_policy" "c5" {
  policy = jsonencode({"Version": "2012-10-17", "Statement": [{"Effect": "Allow", "Action": ["S3:GetObject"], "Resource": "*"}]})
}

resource "aws_iam_policy" "c6" {
  policy = jsonencode({"Version": "2012-10-17", "Statement": [{"Effect": "Allow", "Action": ["S3:*"], "Resource": "*"}]})
}

resource "aws_iam_policy" "c7" {
  policy = jsonencode({"Version": "2012-10-17", "Statement": [{"Effect": "Allow", "Action": ["s3:Get*"], "Resource": "*"}]})
}

resource "aws_iam_policy" "c8" {
  policy = jsonencode({"Version": "2012-10-17", "Statement": [{"Effect": "Allow", "Action": ["s3:List*"], "Resource": "*"}]})
}

resource "aws_iam_policy" "c9" {
  policy = jsonencode({"Version": "2012-10-17", "Statement": [{"Effect": "Allow", "Action": ["s3:PutObject"], "Resource": "*"}]})
}

resource "aws_iam_policy" "c10" {
  policy = jsonencode({"Version": "2012-10-17", "Statement": [{"Effect": "Allow", "Action": ["s3:PutBucketPolicy"], "Resource": "*"}]})
}

resource "aws_iam_policy" "c11" {
  policy = jsonencode({"Version": "2012-10-17", "Statement": [{"Effect": "Allow", "Action": ["iam:*"], "Resource": "*"}]})
}

resource "aws_iam_policy" "c12" {
  policy = jsonencode({"Version": "2012-10-17", "Statement": [{"Effect": "Allow", "Action": ["iam:CreateAccessKey"], "Resource": "*"}]})
}

resource "aws_iam_policy" "c13" {
  policy = jsonencode({"Version": "2012-10-17", "Statement": [{"Effect": "Allow", "Action": ["iam:PassRole", "ec2:RunInstances"], "Resource": "*"}]})
}

resource "aws_iam_policy" "c14" {
  policy = jsonencode({"Version": "2012-10-17", "Statement": [{"Effect": "Allow", "Action": ["iam:PassRole"], "Resource": "*"}]})
}

resource "aws_iam_policy" "c15" {
  policy = jsonencode({"Version": "2012-10-17", "Statement": [{"Effect": "Allow", "Action": ["lambda:UpdateFunctionCode"], "Resource": "*"}]})
}

resource "aws_iam_policy" "c16" {
  policy = jsonencode({"Version": "2012-10-17", "Statement": [{"Effect": "Allow", "Action": ["sts:AssumeRole"], "Resource": "*"}]})
}

resource "aws_iam_policy" "c17" {
  policy = jsonencode({"Version": "2012-10-17", "Statement": [{"Effect": "Allow", "Action": ["ecr:GetAuthorizationToken"], "Resource": "*"}]})
}

resource "aws_iam_policy" "c18" {
  policy = jsonencode({"Version": "2012-10-17", "Statement": [{"Effect": "Allow", "Action": ["ec2:DescribeInstances"], "Resource": "*"}]})
}

resource "aws_iam_policy" "c19" {
  policy = jsonencode({"Version": "2012-10-17", "Statement": [{"Effect": "Allow", "Action": ["logs:CreateLogGroup", "logs:PutLogEvents"], "Resource": "*"}]})
}

resource "aws_iam_policy" "c20" {
  policy = jsonencode({"Version": "2012-10-17", "Statement": [{"Effect": "Allow", "Action": ["kms:*"], "Resource": "*"}]})
}

resource "aws_iam_policy" "c21" {
  policy = jsonencode({"Version": "2012-10-17", "Statement": [{"Effect": "Allow", "Action": ["secretsmanager:GetSecretValue"], "Resource": "*"}]})
}

resource "aws_iam_policy" "c22" {
  policy = jsonencode({"Version": "2012-10-17", "Statement": [{"Effect": "Allow", "Action": ["nothing:Real"], "Resource": "*"}]})
}

resource "aws_iam_policy" "c23" {
  policy = jsonencode({"Version": "2012-10-17", "Statement": [{"Effect": "Allow", "Action": ["s3:NotAThing"], "Resource": "*"}]})
}

resource "aws_iam_policy" "c24" {
  policy = jsonencode({"Version": "2012-10-17", "Statement": [{"Effect": "Allow", "Action": ["s3:Zzz*"], "Resource": "*"}]})
}

resource "aws_iam_policy" "c25" {
  policy = jsonencode({"Version": "2012-10-17", "Statement": [{"Effect": "Allow", "Action": ["ssm:GetParameters"], "Resource": "*"}]})
}

resource "aws_iam_policy" "c26" {
  policy = jsonencode({"Version": "2012-10-17", "Statement": [{"Effect": "Allow", "Action": ["rds-db:connect"], "Resource": "*"}]})
}

resource "aws_iam_policy" "c27" {
  policy = jsonencode({"Version": "2012-10-17", "Statement": [{"Effect": "Allow", "Action": ["*:*"], "Resource": "*"}]})
}

resource "aws_iam_policy" "c28" {
  policy = jsonencode({"Version": "2012-10-17", "Statement": [{"Effect": "Allow", "Action": ["iam:attachrolepolicy", "sts:assumerole"], "Resource": "*"}]})
}

resource "aws_iam_policy" "c29" {
  policy = jsonencode({"Version": "2012-10-17", "Statement": [{"Effect": "Allow", "Action": ["dynamodb:*"], "Resource": "*"}]})
}

resource "aws_iam_policy" "c30" {
  policy = jsonencode({"Version": "2012-10-17", "Statement": [{"Effect": "Allow", "Action": ["ec2:*"], "Resource": "*"}]})
}

resource "aws_iam_policy" "c31" {
  policy = jsonencode({"Version": "2012-10-17", "Statement": [{"Effect": "Allow", "Action": ["*"], "Resource": "arn:aws:s3:::b"}]})
}

resource "aws_iam_policy" "c32" {
  policy = jsonencode({"Version": "2012-10-17", "Statement": [{"Effect": "Allow", "Action": ["s3:*"], "Resource": ["arn:aws:s3:::b", "*"]}]})
}

resource "aws_iam_policy" "c33" {
  policy = jsonencode({"Version": "2012-10-17", "Statement": [{"Effect": "Deny", "Action": ["*"], "Resource": "*"}]})
}

resource "aws_iam_policy" "c34" {
  policy = jsonencode({"Version": "2012-10-17", "Statement": [{"Effect": "Allow", "Action": ["*"], "Resource": "*", "Condition": {"Bool": {"a": "b"}}}]})
}

resource "aws_iam_policy" "c35" {
  policy = jsonencode({"Version": "2012-10-17", "Statement": [{"Effect": "Allow", "Action": "s3:PutObject", "Resource": "arn:aws:s3:::b/*"}]})
}

resource "aws_iam_policy" "c36" {
  policy = jsonencode({"Statement": [{"Effect": "Allow", "Action": "s3:*", "Resource": "*"}, {"Effect": "Deny", "Action": "s3:*", "Resource": "*"}]})
}

resource "aws_iam_policy" "c37" {
  policy = jsonencode({"Statement": [{"Effect": "Allow", "Action": "iam:*", "Resource": "*"}, {"Effect": "Deny", "Action": ["iam:Create*", "iam:Attach*", "iam:Put*", "iam:Update*", "iam:Add*", "iam:Set*", "iam:PassRole"], "Resource": "*"}]})
}

resource "aws_iam_policy" "c38" {
  policy = jsonencode({"Statement": [{"Action": "*", "Resource": "*"}]})
}

resource "aws_iam_policy" "c39" {
  policy = jsonencode({"Statement": [{"Effect": "Allow", "Resource": "*"}]})
}

resource "aws_iam_policy" "c40" {
  policy = jsonencode({"Version": "2012-10-17", "Statement": [{"Effect": "Allow", "NotAction": ["iam:*"], "Resource": "*"}]})
}

resource "aws_iam_policy" "c41" {
  policy = jsonencode({"Version": "2012-10-17", "Statement": [{"Effect": "Deny", "NotAction": ["*"], "Resource": "*"}]})
}

resource "aws_iam_policy" "c42" {
  policy = jsonencode({"Version": "x"})
}

resource "aws_iam_policy" "c43" {
  policy = jsonencode({"Statement": {"Effect": "Allow", "Action": "*", "Resource": "*"}})
}

resource "aws_iam_policy" "c44" {
  policy = jsonencode({"Statement": []})
}

resource "aws_iam_policy" "c45" {
  policy = <<EOF
  {"Version": "2012-10-17", "Statement": [{"Effect": "Allow", "Action": ["*"], "Resource": "*"}]}
  EOF
}

resource "aws_iam_policy" "c46" {
  policy = <<EOF
  {"Version": "2012-10-17", "Statement": [{"Effect": "Allow", "Action": ["s3:*"], "Resource": "*"}]}
  EOF
}

resource "aws_iam_policy" "c47" {
  policy = <<EOF
  {"Version": "2012-10-17", "Statement": [{"Effect": "Allow", "Action": ["s3:GetObject"], "Resource": "*"}]}
  EOF
}

resource "aws_iam_policy" "c48" {
}

resource "aws_iam_policy" "c49" {
  policy = var.unset
}

resource "aws_iam_policy" "c50" {
  policy = data.aws_iam_policy_document.x.json
}

resource "aws_ssoadmin_permission_set_inline_policy" "c51" {
  inline_policy = jsonencode({"Version": "2012-10-17", "Statement": [{"Effect": "Allow", "Action": ["*"], "Resource": "*"}]})
}

resource "aws_ssoadmin_permission_set_inline_policy" "c52" {
  inline_policy = jsonencode({"Version": "2012-10-17", "Statement": [{"Effect": "Allow", "Action": ["s3:*"], "Resource": "*"}]})
}

resource "aws_ssoadmin_permission_set_inline_policy" "c53" {
  inline_policy = jsonencode({"Version": "2012-10-17", "Statement": [{"Effect": "Allow", "Action": ["s3:GetObject"], "Resource": "*"}]})
}

resource "aws_ssoadmin_permission_set_inline_policy" "c54" {
}

data "aws_iam_policy_document" "c55" {
  statement {
  actions = ["*"]
  resources = ["*"]
  }
}

data "aws_iam_policy_document" "c56" {
  statement {
  actions = ["s3:*"]
  resources = ["*"]
  }
}

data "aws_iam_policy_document" "c57" {
  statement {
  actions = ["s3:GetObject"]
  resources = ["*"]
  }
}

data "aws_iam_policy_document" "c58" {
  statement {
  actions = ["s3:getobject"]
  resources = ["*"]
  }
}

data "aws_iam_policy_document" "c59" {
  statement {
  actions = ["S3:GetObject"]
  resources = ["*"]
  }
}

data "aws_iam_policy_document" "c60" {
  statement {
  actions = ["S3:*"]
  resources = ["*"]
  }
}

data "aws_iam_policy_document" "c61" {
  statement {
  actions = ["s3:Get*"]
  resources = ["*"]
  }
}

data "aws_iam_policy_document" "c62" {
  statement {
  actions = ["s3:List*"]
  resources = ["*"]
  }
}

data "aws_iam_policy_document" "c63" {
  statement {
  actions = ["s3:PutObject"]
  resources = ["*"]
  }
}

data "aws_iam_policy_document" "c64" {
  statement {
  actions = ["s3:PutBucketPolicy"]
  resources = ["*"]
  }
}

data "aws_iam_policy_document" "c65" {
  statement {
  actions = ["iam:*"]
  resources = ["*"]
  }
}

data "aws_iam_policy_document" "c66" {
  statement {
  actions = ["iam:CreateAccessKey"]
  resources = ["*"]
  }
}

data "aws_iam_policy_document" "c67" {
  statement {
  actions = ["iam:PassRole", "ec2:RunInstances"]
  resources = ["*"]
  }
}

data "aws_iam_policy_document" "c68" {
  statement {
  actions = ["iam:PassRole"]
  resources = ["*"]
  }
}

data "aws_iam_policy_document" "c69" {
  statement {
  actions = ["lambda:UpdateFunctionCode"]
  resources = ["*"]
  }
}

data "aws_iam_policy_document" "c70" {
  statement {
  actions = ["sts:AssumeRole"]
  resources = ["*"]
  }
}

data "aws_iam_policy_document" "c71" {
  statement {
  actions = ["ecr:GetAuthorizationToken"]
  resources = ["*"]
  }
}

data "aws_iam_policy_document" "c72" {
  statement {
  actions = ["ec2:DescribeInstances"]
  resources = ["*"]
  }
}

data "aws_iam_policy_document" "c73" {
  statement {
  actions = ["logs:CreateLogGroup", "logs:PutLogEvents"]
  resources = ["*"]
  }
}

data "aws_iam_policy_document" "c74" {
  statement {
  actions = ["kms:*"]
  resources = ["*"]
  }
}

data "aws_iam_policy_document" "c75" {
  statement {
  actions = ["secretsmanager:GetSecretValue"]
  resources = ["*"]
  }
}

data "aws_iam_policy_document" "c76" {
  statement {
  actions = ["nothing:Real"]
  resources = ["*"]
  }
}

data "aws_iam_policy_document" "c77" {
  statement {
  actions = ["s3:NotAThing"]
  resources = ["*"]
  }
}

data "aws_iam_policy_document" "c78" {
  statement {
  actions = ["s3:Zzz*"]
  resources = ["*"]
  }
}

data "aws_iam_policy_document" "c79" {
  statement {
  actions = ["ssm:GetParameters"]
  resources = ["*"]
  }
}

data "aws_iam_policy_document" "c80" {
  statement {
  actions = ["rds-db:connect"]
  resources = ["*"]
  }
}

data "aws_iam_policy_document" "c81" {
  statement {
  actions = ["*:*"]
  resources = ["*"]
  }
}

data "aws_iam_policy_document" "c82" {
  statement {
  actions = ["iam:attachrolepolicy", "sts:assumerole"]
  resources = ["*"]
  }
}

data "aws_iam_policy_document" "c83" {
  statement {
  actions = ["dynamodb:*"]
  resources = ["*"]
  }
}

data "aws_iam_policy_document" "c84" {
  statement {
  actions = ["ec2:*"]
  resources = ["*"]
  }
}

data "aws_iam_policy_document" "c85" {
  statement {
  actions = ["*"]
  resources = ["arn:aws:s3:::b"]
  }
}

data "aws_iam_policy_document" "c86" {
  statement {
  actions = ["*"]
  resources = ["*"]
  effect = "Deny"
  }
}

data "aws_iam_policy_document" "c87" {
  statement {
  actions = ["*"]
  resources = ["*"]
  condition {
  test = "Bool"
  variable = "a"
  values = ["b"]
  }
  }
}

data "aws_iam_policy_document" "c88" {
  statement {
  actions = ["*"]
  resources = ["*"]
  effect = "Allow"
  }
}

data "aws_iam_policy_document" "c89" {
  statement {
  actions = ["*"]
  }
}

data "aws_iam_policy_document" "c90" {
  statement {
  resources = ["*"]
  }
}

data "aws_iam_policy_document" "c91" {
  statement {
  resources = ["*"]
  not_actions = ["iam:*"]
  }
}

data "aws_iam_policy_document" "c92" {
  statement {
  actions = ["s3:*"]
  resources = ["*"]
  }
  statement {
  actions = ["s3:*"]
  resources = ["*"]
  effect = "Deny"
  }
}

data "aws_iam_policy_document" "c93" {
  statement {
  actions = ["ec2:DescribeInstances"]
  resources = ["*"]
  }
  statement {
  actions = ["iam:*"]
  resources = ["*"]
  }
}

data "aws_iam_policy_document" "c94" {
}

data "aws_iam_policy_document" "c95" {
  statement {
  actions = var.unset
  resources = ["*"]
  }
}

data "aws_iam_policy_document" "c96" {
  statement {
  actions = ["s3:PutObject", var.unset]
  resources = ["*"]
  }
}

data "aws_iam_policy_document" "c97" {
  statement {
  actions = ["s3:PutObject"]
  resources = [var.unset]
  }
}

data "aws_iam_policy_document" "c98" {
  statement {
  actions = ["s3:PutObject"]
  resources = var.unset
  }
}
