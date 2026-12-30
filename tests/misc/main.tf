variable "unset" {}
variable "yes" {
  default = true
}

resource "aws_network_acl" "c1" {
}

resource "aws_network_acl" "c2" {
  ingress {
  cidr_block = "0.0.0.0/0"
  action = "allow"
  protocol = "-1"
  rule_no = 100
  }
}

resource "aws_network_acl" "c3" {
  ingress {
  cidr_block = "0.0.0.0/0"
  action = "allow"
  protocol = "tcp"
  from_port = 22
  to_port = 22
  rule_no = 100
  }
}

resource "aws_network_acl" "c4" {
  ingress {
  cidr_block = "0.0.0.0/0"
  action = "allow"
  protocol = "tcp"
  from_port = 20
  to_port = 21
  rule_no = 100
  }
}

resource "aws_network_acl" "c5" {
  ingress {
  cidr_block = "0.0.0.0/0"
  action = "allow"
  protocol = "tcp"
  from_port = 0
  to_port = 65535
  rule_no = 100
  }
}

resource "aws_network_acl" "c6" {
  ingress {
  cidr_block = "0.0.0.0/0"
  action = "allow"
  protocol = -1
  from_port = 0
  to_port = 0
  }
}

resource "aws_network_acl" "c7" {
  ingress {
  ipv6_cidr_block = "::/0"
  action = "allow"
  protocol = "tcp"
  from_port = 3000
  to_port = 4000
  rule_no = 100
  }
}

resource "aws_network_acl" "c8" {
  ingress {
  cidr_block = "10.0.0.0/8"
  action = "allow"
  protocol = "-1"
  }
}

resource "aws_network_acl" "c9" {
  ingress {
  cidr_block = "0.0.0.0/0"
  action = "deny"
  protocol = "-1"
  rule_no = 100
  }
}

resource "aws_network_acl" "c10" {
  ingress {
  cidr_block = "0.0.0.0/0"
  action = "allow"
  protocol = "tcp"
  from_port = "22"
  to_port = "22"
  }
}

resource "aws_network_acl" "c11" {
  ingress {
  cidr_block = "0.0.0.0/0"
  action = "allow"
  protocol = "-1"
  rule_no = 200
  }
  ingress {
  cidr_block = "0.0.0.0/0"
  action = "deny"
  protocol = "-1"
  rule_no = 100
  }
}

resource "aws_network_acl" "c12" {
  ingress {
  cidr_block = "0.0.0.0/0"
  action = "deny"
  protocol = "-1"
  rule_no = 200
  }
  ingress {
  cidr_block = "0.0.0.0/0"
  action = "allow"
  protocol = "-1"
  rule_no = 100
  }
}

resource "aws_network_acl" "c13" {
  egress {
  cidr_block = "0.0.0.0/0"
  action = "allow"
  protocol = "-1"
  rule_no = 100
  }
}

resource "aws_network_acl_rule" "c14" {
  network_acl_id = "a"
  cidr_block = "0.0.0.0/0"
  rule_action = "allow"
  protocol = "-1"
  rule_number = 100
}

resource "aws_network_acl_rule" "c15" {
  network_acl_id = "a"
  cidr_block = "0.0.0.0/0"
  rule_action = "allow"
  protocol = "tcp"
  from_port = 22
  to_port = 22
  rule_number = 100
}

resource "aws_network_acl_rule" "c16" {
  network_acl_id = "a"
  cidr_block = "0.0.0.0/0"
  rule_action = "allow"
  protocol = "tcp"
  from_port = 20
  to_port = 21
  rule_number = 100
}

resource "aws_network_acl_rule" "c17" {
  network_acl_id = "a"
  cidr_block = "0.0.0.0/0"
  rule_action = "allow"
  protocol = "tcp"
  from_port = 0
  to_port = 65535
  rule_number = 100
}

resource "aws_network_acl_rule" "c18" {
  network_acl_id = "a"
  cidr_block = "0.0.0.0/0"
  rule_action = "allow"
  protocol = -1
  from_port = 0
  to_port = 0
}

resource "aws_network_acl_rule" "c19" {
  network_acl_id = "a"
  ipv6_cidr_block = "::/0"
  rule_action = "allow"
  protocol = "tcp"
  from_port = 3000
  to_port = 4000
  rule_number = 100
}

resource "aws_network_acl_rule" "c20" {
  network_acl_id = "a"
  cidr_block = "10.0.0.0/8"
  rule_action = "allow"
  protocol = "-1"
}

resource "aws_network_acl_rule" "c21" {
  network_acl_id = "a"
  cidr_block = "0.0.0.0/0"
  rule_action = "deny"
  protocol = "-1"
  rule_number = 100
}

resource "aws_network_acl_rule" "c22" {
  network_acl_id = "a"
  cidr_block = "0.0.0.0/0"
  rule_action = "allow"
  protocol = "tcp"
  from_port = "22"
  to_port = "22"
}

resource "aws_network_acl_rule" "c23" {
  network_acl_id = "a"
  egress = true
  rule_action = "allow"
}

resource "aws_network_acl_rule" "c24" {
  network_acl_id = "a"
  egress = false
  rule_action = "allow"
  cidr_block = "0.0.0.0/0"
  protocol = "-1"
}

resource "aws_network_acl_rule" "c25" {
  network_acl_id = "a"
  from_port = 0
}

resource "aws_network_acl_rule" "c26" {
  network_acl_id = "a"
  from_port = var.unset
  egress = var.unset
}

resource "aws_network_acl_rule" "c27" {
}

resource "aws_lambda_function" "c28" {
}

resource "aws_lambda_function" "c29" {
  kms_key_arn = "k"
}

resource "aws_lambda_function" "c30" {
  kms_key_arn = ""
}

resource "aws_lambda_function" "c31" {
  environment {
  variables = {
  A = "AKIAIOSFODNN7EXAMPLE"
  }
  }
}

resource "aws_lambda_function" "c32" {
  environment {
  variables = {
  A = "wJalrXUtnFEMI/K7MDENG/bPxRfiCYEXAMPLEKEY"
  }
  }
}

resource "aws_lambda_function" "c33" {
  environment {
  variables = {
  A = "hello"
  }
  }
}

resource "aws_lambda_function" "c34" {
  environment {
  variables = {
  A = "key = wJalrXUtnFEMI/K7MDENG/bPxRfiCYEXAMPLEKEY"
  }
  }
}

resource "aws_lambda_function" "c35" {
  environment {
  variables = {
  A = "0123456789abcdef0123456789abcdef01234567"
  }
  }
}

resource "aws_lambda_function" "c36" {
  environment {
  variables = {
  A = "AKIAshort"
  }
  }
}

resource "aws_lambda_function" "c37" {
  environment {
  variables = {
  A = var.unset
  }
  }
}

resource "aws_lambda_function" "c38" {
  environment {
  variables = {
  A = "account_id: 1234-5678-9012"
  }
  }
}

resource "aws_lambda_function" "c39" {
  environment {
  variables = {
  A = "x"
  }
  }
  kms_key_arn = "k"
}

resource "aws_lambda_function" "c40" {
  environment {
  }
  kms_key_arn = ""
}

resource "aws_instance" "c41" {
}

resource "aws_instance" "c42" {
  user_data = "export AWS_ACCESS_KEY_ID=AKIAIOSFODNN7EXAMPLE"
}

resource "aws_instance" "c43" {
  user_data = "aws_secret_access_key=wJalrXUtnFEMI/K7MDENG/bPxRfiCYEXAMPLEKEY"
}

resource "aws_instance" "c44" {
  user_data = "#!/bin/sh"
}

resource "aws_instance" "c45" {
  user_data = <<EOF
  #!/bin/sh
  echo wJalrXUtnFEMI/K7MDENG/bPxRfiCYEXAMPLEKEY
  EOF
}

resource "aws_instance" "c46" {
  user_data = var.unset
}

resource "aws_launch_template" "c47" {
}

resource "aws_launch_template" "c48" {
  user_data = "export AWS_ACCESS_KEY_ID=AKIAIOSFODNN7EXAMPLE"
}

resource "aws_launch_template" "c49" {
  user_data = "aws_secret_access_key=wJalrXUtnFEMI/K7MDENG/bPxRfiCYEXAMPLEKEY"
}

resource "aws_launch_template" "c50" {
  user_data = "#!/bin/sh"
}

resource "aws_launch_template" "c51" {
  user_data = <<EOF
  #!/bin/sh
  echo wJalrXUtnFEMI/K7MDENG/bPxRfiCYEXAMPLEKEY
  EOF
}

resource "aws_launch_template" "c52" {
  user_data = var.unset
}

resource "aws_launch_configuration" "c53" {
}

resource "aws_launch_configuration" "c54" {
  user_data = "export AWS_ACCESS_KEY_ID=AKIAIOSFODNN7EXAMPLE"
}

resource "aws_launch_configuration" "c55" {
  user_data = "aws_secret_access_key=wJalrXUtnFEMI/K7MDENG/bPxRfiCYEXAMPLEKEY"
}

resource "aws_launch_configuration" "c56" {
  user_data = "#!/bin/sh"
}

resource "aws_launch_configuration" "c57" {
  user_data = <<EOF
  #!/bin/sh
  echo wJalrXUtnFEMI/K7MDENG/bPxRfiCYEXAMPLEKEY
  EOF
}

resource "aws_launch_configuration" "c58" {
  user_data = var.unset
}

provider "aws"  {
}

provider "aws"  {
  alias = "a"
  access_key = "AKIAIOSFODNN7EXAMPLE"
}

provider "aws"  {
  alias = "b"
  secret_key = "wJalrXUtnFEMI/K7MDENG/bPxRfiCYEXAMPLEKEY"
}

provider "aws"  {
  alias = "c"
  access_key = var.unset
  secret_key = "x"
}

provider "aws"  {
  alias = "d"
  access_key = "xAKIAIOSFODNN7EXAMPLE"
}

data "aws_iam_policy" "c64" {
  name = "AdministratorAccess"
}

data "aws_iam_policy" "c65" {
  arn = "arn:aws:iam::aws:policy/AdministratorAccess"
}

data "aws_iam_policy" "c66" {
  name = "ReadOnly"
}

data "aws_iam_policy" "c67" {
  name = var.unset
}

data "aws_iam_policy" "c68" {
}

data "aws_iam_policy_document" "c69" {
}

data "aws_iam_policy_document" "c70" {
  statement {
  principals {
  type = "AWS"
  identifiers = ["*"]
  }
  }
}

data "aws_iam_policy_document" "c71" {
  statement {
  principals {
  type = "AWS"
  identifiers = ["*"]
  }
  effect = "Deny"
  }
}

data "aws_iam_policy_document" "c72" {
  statement {
  principals {
  type = "AWS"
  identifiers = ["*"]
  }
  condition {
  test = "StringLike"
  variable = "x"
  values = ["y"]
  }
  }
}

data "aws_iam_policy_document" "c73" {
  statement {
  principals {
  type = "AWS"
  identifiers = ["a"]
  }
  }
}

data "aws_iam_policy_document" "c74" {
  statement {
  principals {
  type = "Service"
  identifiers = ["*"]
  }
  }
}

data "aws_iam_policy_document" "c75" {
  statement {
  principals {
  type = "Federated"
  identifiers = ["arn:aws:iam::1:oidc-provider/token.actions.githubusercontent.com"]
  }
  }
}

data "aws_iam_policy_document" "c76" {
  statement {
  principals {
  type = "Federated"
  identifiers = ["arn:aws:iam::1:oidc-provider/token.actions.githubusercontent.com"]
  }
  condition {
  test = "StringLike"
  variable = "token.actions.githubusercontent.com:sub"
  values = ["*"]
  }
  }
}

data "aws_iam_policy_document" "c77" {
  statement {
  principals {
  type = "Federated"
  identifiers = ["arn:aws:iam::1:oidc-provider/token.actions.githubusercontent.com"]
  }
  condition {
  test = "StringLike"
  variable = "token.actions.githubusercontent.com:sub"
  values = ["repo:org/name:ref:refs/heads/main"]
  }
  }
}

data "aws_iam_policy_document" "c78" {
  statement {
  principals {
  type = "Federated"
  identifiers = ["arn:aws:iam::1:oidc-provider/token.actions.githubusercontent.com"]
  }
  condition {
  test = "StringLike"
  variable = "token.actions.githubusercontent.com:sub"
  values = ["repo:*"]
  }
  }
}

data "aws_iam_policy_document" "c79" {
  statement {
  principals {
  type = "Federated"
  identifiers = ["arn:aws:iam::1:oidc-provider/token.actions.githubusercontent.com"]
  }
  condition {
  test = "StringLike"
  variable = "token.actions.githubusercontent.com:sub"
  values = ["org"]
  }
  }
}

data "aws_iam_policy_document" "c80" {
  statement {
  principals {
  type = "Federated"
  identifiers = ["arn:aws:iam::1:oidc-provider/token.actions.githubusercontent.com"]
  }
  condition {
  test = "StringLike"
  variable = "token.actions.githubusercontent.com:sub"
  values = ["ref:refs/heads/main"]
  }
  }
}

data "aws_iam_policy_document" "c81" {
  statement {
  principals {
  type = "Federated"
  identifiers = ["arn:aws:iam::1:oidc-provider/token.actions.githubusercontent.com"]
  }
  condition {
  test = "StringLike"
  variable = "token.actions.githubusercontent.com:sub"
  values = ["repo:noslash:x"]
  }
  }
}

data "aws_iam_policy_document" "c82" {
  statement {
  principals {
  type = "Federated"
  identifiers = ["arn:aws:iam::1:oidc-provider/token.actions.githubusercontent.com"]
  }
  condition {
  test = "StringLike"
  variable = "token.actions.githubusercontent.com:sub"
  values = ["repo:org/*"]
  }
  }
}

data "aws_iam_policy_document" "c83" {
  statement {
  principals {
  type = "Federated"
  identifiers = ["arn:aws:iam::1:oidc-provider/token.actions.githubusercontent.com"]
  }
  condition {
  test = "StringLike"
  variable = "token.actions.githubusercontent.com:sub"
  values = ["environment:prod"]
  }
  }
}

data "aws_iam_policy_document" "c84" {
  statement {
  principals {
  type = "Federated"
  identifiers = ["arn:aws:iam::1:oidc-provider/token.actions.githubusercontent.com"]
  }
  condition {
  test = "StringLike"
  variable = "token.actions.githubusercontent.com:sub"
  values = ["job_workflow_ref:org/name"]
  }
  }
}

data "aws_iam_policy_document" "c85" {
  statement {
  principals {
  type = "Federated"
  identifiers = ["arn:aws:iam::1:oidc-provider/token.actions.githubusercontent.com"]
  }
  condition {
  test = "StringLike"
  variable = "token.actions.githubusercontent.com:aud"
  values = ["a"]
  }
  }
}

data "aws_iam_policy_document" "c86" {
  statement {
  actions = ["a"]
  }
  statement {
  principals {
  type = "Federated"
  identifiers = ["arn:aws:iam::1:oidc-provider/token.actions.githubusercontent.com"]
  }
  }
}

data "aws_iam_policy_document" "c87" {
  statement {
  principals {
  type = "Federated"
  identifiers = ["other"]
  }
  }
}

resource "aws_iam_role" "c88" {
}

resource "aws_iam_role" "c89" {
  assume_role_policy = jsonencode({"Statement": [{"Effect": "Allow", "Principal": {"Service": "ec2.amazonaws.com"}, "Action": "sts:AssumeRoleWithWebIdentity"}]})
}

resource "aws_iam_role" "c90" {
  assume_role_policy = jsonencode({"Statement": [{"Effect": "Allow", "Principal": {"Federated": "arn:aws:iam::1:oidc-provider/token.actions.githubusercontent.com"}, "Action": "sts:AssumeRoleWithWebIdentity"}]})
}

resource "aws_iam_role" "c91" {
  assume_role_policy = jsonencode({"Statement": [{"Effect": "Allow", "Principal": {"Federated": "arn:aws:iam::1:oidc-provider/token.actions.githubusercontent.com"}, "Action": "sts:AssumeRoleWithWebIdentity", "Condition": {}}]})
}

resource "aws_iam_role" "c92" {
  assume_role_policy = jsonencode({"Statement": [{"Effect": "Allow", "Principal": {"Federated": "arn:aws:iam::1:oidc-provider/token.actions.githubusercontent.com"}, "Action": "sts:AssumeRoleWithWebIdentity", "Condition": {"StringEquals": {"token.actions.githubusercontent.com:aud": "a"}}}]})
}

resource "aws_iam_role" "c93" {
  assume_role_policy = jsonencode({"Statement": [{"Effect": "Allow", "Principal": {"Federated": "arn:aws:iam::1:oidc-provider/token.actions.githubusercontent.com"}, "Action": "sts:AssumeRoleWithWebIdentity", "Condition": {"StringLike": {"token.actions.githubusercontent.com:sub": "*"}}}]})
}

resource "aws_iam_role" "c94" {
  assume_role_policy = jsonencode({"Statement": [{"Effect": "Allow", "Principal": {"Federated": "arn:aws:iam::1:oidc-provider/token.actions.githubusercontent.com"}, "Action": "sts:AssumeRoleWithWebIdentity", "Condition": {"StringLike": {"token.actions.githubusercontent.com:sub": "repo:org/name:ref:refs/heads/main"}}}]})
}

resource "aws_iam_role" "c95" {
  assume_role_policy = jsonencode({"Statement": [{"Effect": "Allow", "Principal": {"Federated": "arn:aws:iam::1:oidc-provider/token.actions.githubusercontent.com"}, "Action": "sts:AssumeRoleWithWebIdentity", "Condition": {"StringLike": {"token.actions.githubusercontent.com:sub": "repo:*"}}}]})
}

resource "aws_iam_role" "c96" {
  assume_role_policy = jsonencode({"Statement": [{"Effect": "Allow", "Principal": {"Federated": "arn:aws:iam::1:oidc-provider/token.actions.githubusercontent.com"}, "Action": "sts:AssumeRoleWithWebIdentity", "Condition": {"StringLike": {"token.actions.githubusercontent.com:sub": "org"}}}]})
}

resource "aws_iam_role" "c97" {
  assume_role_policy = jsonencode({"Statement": [{"Effect": "Allow", "Principal": {"Federated": "arn:aws:iam::1:oidc-provider/token.actions.githubusercontent.com"}, "Action": "sts:AssumeRoleWithWebIdentity", "Condition": {"StringLike": {"token.actions.githubusercontent.com:sub": "ref:refs/heads/main"}}}]})
}

resource "aws_iam_role" "c98" {
  assume_role_policy = jsonencode({"Statement": [{"Effect": "Allow", "Principal": {"Federated": "arn:aws:iam::1:oidc-provider/token.actions.githubusercontent.com"}, "Action": "sts:AssumeRoleWithWebIdentity", "Condition": {"StringLike": {"token.actions.githubusercontent.com:sub": "repo:noslash:x"}}}]})
}

resource "aws_iam_role" "c99" {
  assume_role_policy = jsonencode({"Statement": [{"Effect": "Allow", "Principal": {"Federated": "arn:aws:iam::1:oidc-provider/token.actions.githubusercontent.com"}, "Action": "sts:AssumeRoleWithWebIdentity", "Condition": {"StringLike": {"token.actions.githubusercontent.com:sub": "repo:org/*"}}}]})
}

resource "aws_iam_role" "c100" {
  assume_role_policy = jsonencode({"Statement": [{"Effect": "Allow", "Principal": {"Federated": "arn:aws:iam::1:oidc-provider/token.actions.githubusercontent.com"}, "Action": "sts:AssumeRoleWithWebIdentity", "Condition": {"StringLike": {"token.actions.githubusercontent.com:sub": "environment:prod"}}}]})
}

resource "aws_iam_role" "c101" {
  assume_role_policy = jsonencode({"Statement": [{"Effect": "Allow", "Principal": {"Federated": "arn:aws:iam::1:oidc-provider/token.actions.githubusercontent.com"}, "Action": "sts:AssumeRoleWithWebIdentity", "Condition": {"StringLike": {"token.actions.githubusercontent.com:sub": "job_workflow_ref:org/name"}}}]})
}

resource "aws_iam_role" "c102" {
  assume_role_policy = jsonencode({"Statement": [{"Effect": "Allow", "Principal": {"Federated": "arn:aws:iam::1:oidc-provider/token.actions.githubusercontent.com"}, "Action": "sts:AssumeRoleWithWebIdentity", "Condition": {"StringLike": {"token.actions.githubusercontent.com:sub": ["repo:org/name", "*"]}}}]})
}

resource "aws_iam_role" "c103" {
  assume_role_policy = <<EOF
  {"Statement": [{"Effect": "Allow", "Principal": {"Service": "ec2.amazonaws.com"}, "Action": "sts:AssumeRoleWithWebIdentity"}]}
  EOF
}

resource "aws_iam_role" "c104" {
  assume_role_policy = <<EOF
  {"Statement": [{"Effect": "Allow", "Principal": {"Federated": "arn:aws:iam::1:oidc-provider/token.actions.githubusercontent.com"}, "Action": "sts:AssumeRoleWithWebIdentity"}]}
  EOF
}

resource "aws_iam_role" "c105" {
  assume_role_policy = <<EOF
  {"Statement": [{"Effect": "Allow", "Principal": {"Federated": "arn:aws:iam::1:oidc-provider/token.actions.githubusercontent.com"}, "Action": "sts:AssumeRoleWithWebIdentity", "Condition": {}}]}
  EOF
}

resource "aws_iam_role" "c106" {
  assume_role_policy = <<EOF
  {"Statement": [{"Effect": "Allow", "Principal": {"Federated": "arn:aws:iam::1:oidc-provider/token.actions.githubusercontent.com"}, "Action": "sts:AssumeRoleWithWebIdentity", "Condition": {"StringEquals": {"token.actions.githubusercontent.com:aud": "a"}}}]}
  EOF
}

resource "aws_iam_role" "c107" {
  assume_role_policy = <<EOF
  {"Statement": [{"Effect": "Allow", "Principal": {"Federated": "arn:aws:iam::1:oidc-provider/token.actions.githubusercontent.com"}, "Action": "sts:AssumeRoleWithWebIdentity", "Condition": {"StringLike": {"token.actions.githubusercontent.com:sub": "*"}}}]}
  EOF
}

resource "aws_iam_role" "c108" {
  assume_role_policy = var.unset
}

resource "aws_s3_bucket_acl" "c109" {
}

resource "aws_s3_bucket_acl" "c110" {
  access_control_policy {
  grant {
  permission = "FULL_CONTROL"
  grantee {
  type = "Group"
  uri = "http://acs.amazonaws.com/groups/global/AllUsers"
  }
  }
  }
}

resource "aws_s3_bucket_acl" "c111" {
  access_control_policy {
  grant {
  permission = "READ_ACP"
  grantee {
  type = "Group"
  uri = "http://acs.amazonaws.com/groups/global/AllUsers"
  }
  }
  }
}

resource "aws_s3_bucket_acl" "c112" {
  access_control_policy {
  grant {
  permission = "READ"
  grantee {
  type = "Group"
  uri = "http://acs.amazonaws.com/groups/global/AllUsers"
  }
  }
  }
}

resource "aws_s3_bucket_acl" "c113" {
  access_control_policy {
  grant {
  permission = "FULL_CONTROL"
  grantee {
  type = "Group"
  uri = "x"
  }
  }
  }
}

resource "aws_transfer_server" "c114" {
}

resource "aws_transfer_server" "c115" {
  security_policy_name = "TransferSecurityPolicy-2018-11"
}

resource "aws_transfer_server" "c116" {
  security_policy_name = "TransferSecurityPolicy-2024-01"
}

resource "aws_transfer_server" "c117" {
  security_policy_name = "TransferSecurityPolicy-2026-08"
}

resource "aws_transfer_server" "c118" {
  security_policy_name = "TransferSecurityPolicy-FIPS-2025-03"
}

resource "aws_transfer_server" "c119" {
  security_policy_name = var.unset
}

data "aws_ami" "c120" {
}

data "aws_ami" "c121" {
  owners = ["amazon"]
}

data "aws_ami" "c122" {
  owners = []
}

data "aws_ami" "c123" {
  filter {
  name = "name"
  values = ["ubuntu-*"]
  }
}

data "aws_ami" "c124" {
  filter {
  name = "name"
  values = ["ubuntu"]
  }
}

data "aws_ami" "c125" {
  filter {
  name = "arch"
  values = ["*"]
  }
}

data "aws_ami" "c126" {
  filter {
  name = "arch"
  values = ["x"]
  }
  filter {
  name = "name"
  values = ["a?"]
  }
}
