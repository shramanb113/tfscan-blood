variable "unset" {}
variable "yes" {
  default = true
}

resource "aws_ecr_repository_policy" "c1" {
  policy = jsonencode({"Version": "2012-10-17", "Statement": [{"Effect": "Allow", "Principal": "*", "Action": "sqs:SendMessage", "Resource": "*"}]})
}

resource "aws_ecr_repository_policy" "c2" {
  policy = jsonencode({"Version": "2012-10-17", "Statement": [{"Effect": "Allow", "Principal": {"AWS": "*"}, "Action": ["s3:GetObject"], "Resource": "*"}]})
}

resource "aws_ecr_repository_policy" "c3" {
  policy = jsonencode({"Version": "2012-10-17", "Statement": [{"Effect": "Allow", "Principal": {"AWS": ["*"]}, "Action": "s3:GetObject", "Resource": "*"}]})
}

resource "aws_ecr_repository_policy" "c4" {
  policy = jsonencode({"Version": "2012-10-17", "Statement": [{"Effect": "Allow", "Principal": {"AWS": "arn:aws:iam::123456789012:root"}, "Action": "s3:GetObject", "Resource": "*"}]})
}

resource "aws_ecr_repository_policy" "c5" {
  policy = jsonencode({"Version": "2012-10-17", "Statement": [{"Effect": "Deny", "Principal": "*", "Action": "s3:*", "Resource": "*"}]})
}

resource "aws_ecr_repository_policy" "c6" {
  policy = jsonencode({"Version": "2012-10-17", "Statement": [{"Effect": "Allow", "Principal": "*", "Action": "s3:GetObject", "Condition": {"StringEquals": {"aws:PrincipalOrgID": "o-abc"}}}]})
}

resource "aws_ecr_repository_policy" "c7" {
  policy = jsonencode({"Version": "2012-10-17", "Statement": [{"Effect": "Allow", "Principal": "*", "Action": "s3:GetObject", "Condition": {"StringLike": {"aws:SourceArn": "*"}}}]})
}

resource "aws_ecr_repository_policy" "c8" {
  policy = jsonencode({"Version": "2012-10-17", "Statement": [{"Effect": "Allow", "Principal": "*", "Action": "s3:GetObject", "Condition": {"ArnLike": {"aws:SourceArn": "arn:aws:s3:::b"}}}]})
}

resource "aws_ecr_repository_policy" "c9" {
  policy = jsonencode({"Version": "2012-10-17", "Statement": [{"Effect": "Allow", "Principal": "*", "Action": "s3:GetObject", "Condition": {"ArnEquals": {"aws:PrincipalArn": "arn:aws:iam::*:role/x"}}}]})
}

resource "aws_ecr_repository_policy" "c10" {
  policy = jsonencode({"Version": "2012-10-17", "Statement": [{"Effect": "Allow", "Principal": "*", "Action": "s3:GetObject", "Condition": {"Bool": {"aws:SecureTransport": "true"}}}]})
}

resource "aws_ecr_repository_policy" "c11" {
  policy = jsonencode({"Version": "2012-10-17", "Statement": [{"Effect": "Allow", "Principal": "*", "Action": "s3:GetObject", "Condition": {"IpAddress": {"aws:SourceIp": "0.0.0.0/0"}}}]})
}

resource "aws_ecr_repository_policy" "c12" {
  policy = jsonencode({"Version": "2012-10-17", "Statement": [{"Effect": "Allow", "Principal": "*", "Action": "s3:GetObject", "Condition": {"StringLike": {"aws:userid": "AIDA:*"}}}]})
}

resource "aws_ecr_repository_policy" "c13" {
  policy = jsonencode({"Version": "2012-10-17", "Statement": [{"Effect": "Allow", "Principal": {"Service": "s3.amazonaws.com"}, "Action": "sns:Publish"}]})
}

resource "aws_ecr_repository_policy" "c14" {
  policy = jsonencode({"Version": "2012-10-17", "Statement": [{"Principal": "*", "Action": "s3:GetObject"}]})
}

resource "aws_ecr_repository_policy" "c15" {
  policy = jsonencode({"Version": "2012-10-17", "Statement": [{"Effect": "Deny", "Principal": "*", "Action": "s3:*", "Resource": "*"}]})
}

resource "aws_ecr_repository_policy" "c16" {
  policy = jsonencode({"Version": "2012-10-17", "Statement": [{"Effect": "Deny", "Principal": {"AWS": "*"}, "Action": ["s3:PutBucketPolicy"], "Resource": "*"}]})
}

resource "aws_ecr_repository_policy" "c17" {
  policy = jsonencode({"Version": "2012-10-17", "Statement": [{"Effect": "Deny", "Principal": "*", "Action": "s3:GetObject", "Resource": "*"}]})
}

resource "aws_ecr_repository_policy" "c18" {
  policy = <<EOF
  {"Version": "2012-10-17", "Statement": [{"Effect": "Allow", "Principal": "*", "Action": "sqs:SendMessage", "Resource": "*"}]}
  EOF
}

resource "aws_ecr_repository_policy" "c19" {
  policy = <<EOF
  {"Version": "2012-10-17", "Statement": [{"Effect": "Allow", "Principal": {"AWS": "*"}, "Action": ["s3:GetObject"], "Resource": "*"}]}
  EOF
}

resource "aws_ecr_repository_policy" "c20" {
  policy = <<EOF
  {"Version": "2012-10-17", "Statement": [{"Effect": "Allow", "Principal": {"AWS": ["*"]}, "Action": "s3:GetObject", "Resource": "*"}]}
  EOF
}

resource "aws_ecr_repository_policy" "c21" {
  policy = <<EOF
  {"Version": "2012-10-17", "Statement": [{"Effect": "Allow", "Principal": {"AWS": "arn:aws:iam::123456789012:root"}, "Action": "s3:GetObject", "Resource": "*"}]}
  EOF
}

resource "aws_ecr_repository_policy" "c22" {
}

resource "aws_ecr_repository_policy" "c23" {
  policy = var.unset
}

resource "aws_ecr_repository_policy" "c24" {
  policy = ""
}

resource "aws_ecr_repository_policy" "c25" {
  policy = "not json"
}

resource "aws_ecr_repository_policy" "c26" {
  policy = data.aws_iam_policy_document.x.json
}

resource "aws_kms_key" "c27" {
  policy = jsonencode({"Version": "2012-10-17", "Statement": [{"Effect": "Allow", "Principal": "*", "Action": "sqs:SendMessage", "Resource": "*"}]})
}

resource "aws_kms_key" "c28" {
  policy = jsonencode({"Version": "2012-10-17", "Statement": [{"Effect": "Allow", "Principal": {"AWS": "*"}, "Action": ["s3:GetObject"], "Resource": "*"}]})
}

resource "aws_kms_key" "c29" {
  policy = jsonencode({"Version": "2012-10-17", "Statement": [{"Effect": "Allow", "Principal": {"AWS": ["*"]}, "Action": "s3:GetObject", "Resource": "*"}]})
}

resource "aws_kms_key" "c30" {
  policy = jsonencode({"Version": "2012-10-17", "Statement": [{"Effect": "Allow", "Principal": {"AWS": "arn:aws:iam::123456789012:root"}, "Action": "s3:GetObject", "Resource": "*"}]})
}

resource "aws_kms_key" "c31" {
  policy = jsonencode({"Version": "2012-10-17", "Statement": [{"Effect": "Deny", "Principal": "*", "Action": "s3:*", "Resource": "*"}]})
}

resource "aws_kms_key" "c32" {
  policy = jsonencode({"Version": "2012-10-17", "Statement": [{"Effect": "Allow", "Principal": "*", "Action": "s3:GetObject", "Condition": {"StringEquals": {"aws:PrincipalOrgID": "o-abc"}}}]})
}

resource "aws_kms_key" "c33" {
  policy = jsonencode({"Version": "2012-10-17", "Statement": [{"Effect": "Allow", "Principal": "*", "Action": "s3:GetObject", "Condition": {"StringLike": {"aws:SourceArn": "*"}}}]})
}

resource "aws_kms_key" "c34" {
  policy = jsonencode({"Version": "2012-10-17", "Statement": [{"Effect": "Allow", "Principal": "*", "Action": "s3:GetObject", "Condition": {"ArnLike": {"aws:SourceArn": "arn:aws:s3:::b"}}}]})
}

resource "aws_kms_key" "c35" {
  policy = jsonencode({"Version": "2012-10-17", "Statement": [{"Effect": "Allow", "Principal": "*", "Action": "s3:GetObject", "Condition": {"ArnEquals": {"aws:PrincipalArn": "arn:aws:iam::*:role/x"}}}]})
}

resource "aws_kms_key" "c36" {
  policy = jsonencode({"Version": "2012-10-17", "Statement": [{"Effect": "Allow", "Principal": "*", "Action": "s3:GetObject", "Condition": {"Bool": {"aws:SecureTransport": "true"}}}]})
}

resource "aws_kms_key" "c37" {
  policy = jsonencode({"Version": "2012-10-17", "Statement": [{"Effect": "Allow", "Principal": "*", "Action": "s3:GetObject", "Condition": {"IpAddress": {"aws:SourceIp": "0.0.0.0/0"}}}]})
}

resource "aws_kms_key" "c38" {
  policy = jsonencode({"Version": "2012-10-17", "Statement": [{"Effect": "Allow", "Principal": "*", "Action": "s3:GetObject", "Condition": {"StringLike": {"aws:userid": "AIDA:*"}}}]})
}

resource "aws_kms_key" "c39" {
  policy = jsonencode({"Version": "2012-10-17", "Statement": [{"Effect": "Allow", "Principal": {"Service": "s3.amazonaws.com"}, "Action": "sns:Publish"}]})
}

resource "aws_kms_key" "c40" {
  policy = jsonencode({"Version": "2012-10-17", "Statement": [{"Principal": "*", "Action": "s3:GetObject"}]})
}

resource "aws_kms_key" "c41" {
  policy = jsonencode({"Version": "2012-10-17", "Statement": [{"Effect": "Deny", "Principal": "*", "Action": "s3:*", "Resource": "*"}]})
}

resource "aws_kms_key" "c42" {
  policy = jsonencode({"Version": "2012-10-17", "Statement": [{"Effect": "Deny", "Principal": {"AWS": "*"}, "Action": ["s3:PutBucketPolicy"], "Resource": "*"}]})
}

resource "aws_kms_key" "c43" {
  policy = jsonencode({"Version": "2012-10-17", "Statement": [{"Effect": "Deny", "Principal": "*", "Action": "s3:GetObject", "Resource": "*"}]})
}

resource "aws_kms_key" "c44" {
  policy = <<EOF
  {"Version": "2012-10-17", "Statement": [{"Effect": "Allow", "Principal": "*", "Action": "sqs:SendMessage", "Resource": "*"}]}
  EOF
}

resource "aws_kms_key" "c45" {
  policy = <<EOF
  {"Version": "2012-10-17", "Statement": [{"Effect": "Allow", "Principal": {"AWS": "*"}, "Action": ["s3:GetObject"], "Resource": "*"}]}
  EOF
}

resource "aws_kms_key" "c46" {
  policy = <<EOF
  {"Version": "2012-10-17", "Statement": [{"Effect": "Allow", "Principal": {"AWS": ["*"]}, "Action": "s3:GetObject", "Resource": "*"}]}
  EOF
}

resource "aws_kms_key" "c47" {
  policy = <<EOF
  {"Version": "2012-10-17", "Statement": [{"Effect": "Allow", "Principal": {"AWS": "arn:aws:iam::123456789012:root"}, "Action": "s3:GetObject", "Resource": "*"}]}
  EOF
}

resource "aws_kms_key" "c48" {
}

resource "aws_kms_key" "c49" {
  policy = var.unset
}

resource "aws_kms_key" "c50" {
  policy = ""
}

resource "aws_kms_key" "c51" {
  policy = "not json"
}

resource "aws_kms_key" "c52" {
  policy = data.aws_iam_policy_document.x.json
}

resource "aws_s3_bucket_policy" "c53" {
  policy = jsonencode({"Version": "2012-10-17", "Statement": [{"Effect": "Allow", "Principal": "*", "Action": "sqs:SendMessage", "Resource": "*"}]})
}

resource "aws_s3_bucket_policy" "c54" {
  policy = jsonencode({"Version": "2012-10-17", "Statement": [{"Effect": "Allow", "Principal": {"AWS": "*"}, "Action": ["s3:GetObject"], "Resource": "*"}]})
}

resource "aws_s3_bucket_policy" "c55" {
  policy = jsonencode({"Version": "2012-10-17", "Statement": [{"Effect": "Allow", "Principal": {"AWS": ["*"]}, "Action": "s3:GetObject", "Resource": "*"}]})
}

resource "aws_s3_bucket_policy" "c56" {
  policy = jsonencode({"Version": "2012-10-17", "Statement": [{"Effect": "Allow", "Principal": {"AWS": "arn:aws:iam::123456789012:root"}, "Action": "s3:GetObject", "Resource": "*"}]})
}

resource "aws_s3_bucket_policy" "c57" {
  policy = jsonencode({"Version": "2012-10-17", "Statement": [{"Effect": "Deny", "Principal": "*", "Action": "s3:*", "Resource": "*"}]})
}

resource "aws_s3_bucket_policy" "c58" {
  policy = jsonencode({"Version": "2012-10-17", "Statement": [{"Effect": "Allow", "Principal": "*", "Action": "s3:GetObject", "Condition": {"StringEquals": {"aws:PrincipalOrgID": "o-abc"}}}]})
}

resource "aws_s3_bucket_policy" "c59" {
  policy = jsonencode({"Version": "2012-10-17", "Statement": [{"Effect": "Allow", "Principal": "*", "Action": "s3:GetObject", "Condition": {"StringLike": {"aws:SourceArn": "*"}}}]})
}

resource "aws_s3_bucket_policy" "c60" {
  policy = jsonencode({"Version": "2012-10-17", "Statement": [{"Effect": "Allow", "Principal": "*", "Action": "s3:GetObject", "Condition": {"ArnLike": {"aws:SourceArn": "arn:aws:s3:::b"}}}]})
}

resource "aws_s3_bucket_policy" "c61" {
  policy = jsonencode({"Version": "2012-10-17", "Statement": [{"Effect": "Allow", "Principal": "*", "Action": "s3:GetObject", "Condition": {"ArnEquals": {"aws:PrincipalArn": "arn:aws:iam::*:role/x"}}}]})
}

resource "aws_s3_bucket_policy" "c62" {
  policy = jsonencode({"Version": "2012-10-17", "Statement": [{"Effect": "Allow", "Principal": "*", "Action": "s3:GetObject", "Condition": {"Bool": {"aws:SecureTransport": "true"}}}]})
}

resource "aws_s3_bucket_policy" "c63" {
  policy = jsonencode({"Version": "2012-10-17", "Statement": [{"Effect": "Allow", "Principal": "*", "Action": "s3:GetObject", "Condition": {"IpAddress": {"aws:SourceIp": "0.0.0.0/0"}}}]})
}

resource "aws_s3_bucket_policy" "c64" {
  policy = jsonencode({"Version": "2012-10-17", "Statement": [{"Effect": "Allow", "Principal": "*", "Action": "s3:GetObject", "Condition": {"StringLike": {"aws:userid": "AIDA:*"}}}]})
}

resource "aws_s3_bucket_policy" "c65" {
  policy = jsonencode({"Version": "2012-10-17", "Statement": [{"Effect": "Allow", "Principal": {"Service": "s3.amazonaws.com"}, "Action": "sns:Publish"}]})
}

resource "aws_s3_bucket_policy" "c66" {
  policy = jsonencode({"Version": "2012-10-17", "Statement": [{"Principal": "*", "Action": "s3:GetObject"}]})
}

resource "aws_s3_bucket_policy" "c67" {
  policy = jsonencode({"Version": "2012-10-17", "Statement": [{"Effect": "Deny", "Principal": "*", "Action": "s3:*", "Resource": "*"}]})
}

resource "aws_s3_bucket_policy" "c68" {
  policy = jsonencode({"Version": "2012-10-17", "Statement": [{"Effect": "Deny", "Principal": {"AWS": "*"}, "Action": ["s3:PutBucketPolicy"], "Resource": "*"}]})
}

resource "aws_s3_bucket_policy" "c69" {
  policy = jsonencode({"Version": "2012-10-17", "Statement": [{"Effect": "Deny", "Principal": "*", "Action": "s3:GetObject", "Resource": "*"}]})
}

resource "aws_s3_bucket_policy" "c70" {
  policy = <<EOF
  {"Version": "2012-10-17", "Statement": [{"Effect": "Allow", "Principal": "*", "Action": "sqs:SendMessage", "Resource": "*"}]}
  EOF
}

resource "aws_s3_bucket_policy" "c71" {
  policy = <<EOF
  {"Version": "2012-10-17", "Statement": [{"Effect": "Allow", "Principal": {"AWS": "*"}, "Action": ["s3:GetObject"], "Resource": "*"}]}
  EOF
}

resource "aws_s3_bucket_policy" "c72" {
  policy = <<EOF
  {"Version": "2012-10-17", "Statement": [{"Effect": "Allow", "Principal": {"AWS": ["*"]}, "Action": "s3:GetObject", "Resource": "*"}]}
  EOF
}

resource "aws_s3_bucket_policy" "c73" {
  policy = <<EOF
  {"Version": "2012-10-17", "Statement": [{"Effect": "Allow", "Principal": {"AWS": "arn:aws:iam::123456789012:root"}, "Action": "s3:GetObject", "Resource": "*"}]}
  EOF
}

resource "aws_s3_bucket_policy" "c74" {
}

resource "aws_s3_bucket_policy" "c75" {
  policy = var.unset
}

resource "aws_s3_bucket_policy" "c76" {
  policy = ""
}

resource "aws_s3_bucket_policy" "c77" {
  policy = "not json"
}

resource "aws_s3_bucket_policy" "c78" {
  policy = data.aws_iam_policy_document.x.json
}

resource "aws_sqs_queue_policy" "c79" {
  policy = jsonencode({"Version": "2012-10-17", "Statement": [{"Effect": "Allow", "Principal": "*", "Action": "sqs:SendMessage", "Resource": "*"}]})
}

resource "aws_sqs_queue_policy" "c80" {
  policy = jsonencode({"Version": "2012-10-17", "Statement": [{"Effect": "Allow", "Principal": {"AWS": "*"}, "Action": ["s3:GetObject"], "Resource": "*"}]})
}

resource "aws_sqs_queue_policy" "c81" {
  policy = jsonencode({"Version": "2012-10-17", "Statement": [{"Effect": "Allow", "Principal": {"AWS": ["*"]}, "Action": "s3:GetObject", "Resource": "*"}]})
}

resource "aws_sqs_queue_policy" "c82" {
  policy = jsonencode({"Version": "2012-10-17", "Statement": [{"Effect": "Allow", "Principal": {"AWS": "arn:aws:iam::123456789012:root"}, "Action": "s3:GetObject", "Resource": "*"}]})
}

resource "aws_sqs_queue_policy" "c83" {
  policy = jsonencode({"Version": "2012-10-17", "Statement": [{"Effect": "Deny", "Principal": "*", "Action": "s3:*", "Resource": "*"}]})
}

resource "aws_sqs_queue_policy" "c84" {
  policy = jsonencode({"Version": "2012-10-17", "Statement": [{"Effect": "Allow", "Principal": "*", "Action": "s3:GetObject", "Condition": {"StringEquals": {"aws:PrincipalOrgID": "o-abc"}}}]})
}

resource "aws_sqs_queue_policy" "c85" {
  policy = jsonencode({"Version": "2012-10-17", "Statement": [{"Effect": "Allow", "Principal": "*", "Action": "s3:GetObject", "Condition": {"StringLike": {"aws:SourceArn": "*"}}}]})
}

resource "aws_sqs_queue_policy" "c86" {
  policy = jsonencode({"Version": "2012-10-17", "Statement": [{"Effect": "Allow", "Principal": "*", "Action": "s3:GetObject", "Condition": {"ArnLike": {"aws:SourceArn": "arn:aws:s3:::b"}}}]})
}

resource "aws_sqs_queue_policy" "c87" {
  policy = jsonencode({"Version": "2012-10-17", "Statement": [{"Effect": "Allow", "Principal": "*", "Action": "s3:GetObject", "Condition": {"ArnEquals": {"aws:PrincipalArn": "arn:aws:iam::*:role/x"}}}]})
}

resource "aws_sqs_queue_policy" "c88" {
  policy = jsonencode({"Version": "2012-10-17", "Statement": [{"Effect": "Allow", "Principal": "*", "Action": "s3:GetObject", "Condition": {"Bool": {"aws:SecureTransport": "true"}}}]})
}

resource "aws_sqs_queue_policy" "c89" {
  policy = jsonencode({"Version": "2012-10-17", "Statement": [{"Effect": "Allow", "Principal": "*", "Action": "s3:GetObject", "Condition": {"IpAddress": {"aws:SourceIp": "0.0.0.0/0"}}}]})
}

resource "aws_sqs_queue_policy" "c90" {
  policy = jsonencode({"Version": "2012-10-17", "Statement": [{"Effect": "Allow", "Principal": "*", "Action": "s3:GetObject", "Condition": {"StringLike": {"aws:userid": "AIDA:*"}}}]})
}

resource "aws_sqs_queue_policy" "c91" {
  policy = jsonencode({"Version": "2012-10-17", "Statement": [{"Effect": "Allow", "Principal": {"Service": "s3.amazonaws.com"}, "Action": "sns:Publish"}]})
}

resource "aws_sqs_queue_policy" "c92" {
  policy = jsonencode({"Version": "2012-10-17", "Statement": [{"Principal": "*", "Action": "s3:GetObject"}]})
}

resource "aws_sqs_queue_policy" "c93" {
  policy = jsonencode({"Version": "2012-10-17", "Statement": [{"Effect": "Deny", "Principal": "*", "Action": "s3:*", "Resource": "*"}]})
}

resource "aws_sqs_queue_policy" "c94" {
  policy = jsonencode({"Version": "2012-10-17", "Statement": [{"Effect": "Deny", "Principal": {"AWS": "*"}, "Action": ["s3:PutBucketPolicy"], "Resource": "*"}]})
}

resource "aws_sqs_queue_policy" "c95" {
  policy = jsonencode({"Version": "2012-10-17", "Statement": [{"Effect": "Deny", "Principal": "*", "Action": "s3:GetObject", "Resource": "*"}]})
}

resource "aws_sqs_queue_policy" "c96" {
  policy = <<EOF
  {"Version": "2012-10-17", "Statement": [{"Effect": "Allow", "Principal": "*", "Action": "sqs:SendMessage", "Resource": "*"}]}
  EOF
}

resource "aws_sqs_queue_policy" "c97" {
  policy = <<EOF
  {"Version": "2012-10-17", "Statement": [{"Effect": "Allow", "Principal": {"AWS": "*"}, "Action": ["s3:GetObject"], "Resource": "*"}]}
  EOF
}

resource "aws_sqs_queue_policy" "c98" {
  policy = <<EOF
  {"Version": "2012-10-17", "Statement": [{"Effect": "Allow", "Principal": {"AWS": ["*"]}, "Action": "s3:GetObject", "Resource": "*"}]}
  EOF
}

resource "aws_sqs_queue_policy" "c99" {
  policy = <<EOF
  {"Version": "2012-10-17", "Statement": [{"Effect": "Allow", "Principal": {"AWS": "arn:aws:iam::123456789012:root"}, "Action": "s3:GetObject", "Resource": "*"}]}
  EOF
}

resource "aws_sqs_queue_policy" "c100" {
}

resource "aws_sqs_queue_policy" "c101" {
  policy = var.unset
}

resource "aws_sqs_queue_policy" "c102" {
  policy = ""
}

resource "aws_sqs_queue_policy" "c103" {
  policy = "not json"
}

resource "aws_sqs_queue_policy" "c104" {
  policy = data.aws_iam_policy_document.x.json
}

resource "aws_sns_topic_policy" "c105" {
  policy = jsonencode({"Version": "2012-10-17", "Statement": [{"Effect": "Allow", "Principal": "*", "Action": "sqs:SendMessage", "Resource": "*"}]})
}

resource "aws_sns_topic_policy" "c106" {
  policy = jsonencode({"Version": "2012-10-17", "Statement": [{"Effect": "Allow", "Principal": {"AWS": "*"}, "Action": ["s3:GetObject"], "Resource": "*"}]})
}

resource "aws_sns_topic_policy" "c107" {
  policy = jsonencode({"Version": "2012-10-17", "Statement": [{"Effect": "Allow", "Principal": {"AWS": ["*"]}, "Action": "s3:GetObject", "Resource": "*"}]})
}

resource "aws_sns_topic_policy" "c108" {
  policy = jsonencode({"Version": "2012-10-17", "Statement": [{"Effect": "Allow", "Principal": {"AWS": "arn:aws:iam::123456789012:root"}, "Action": "s3:GetObject", "Resource": "*"}]})
}

resource "aws_sns_topic_policy" "c109" {
  policy = jsonencode({"Version": "2012-10-17", "Statement": [{"Effect": "Deny", "Principal": "*", "Action": "s3:*", "Resource": "*"}]})
}

resource "aws_sns_topic_policy" "c110" {
  policy = jsonencode({"Version": "2012-10-17", "Statement": [{"Effect": "Allow", "Principal": "*", "Action": "s3:GetObject", "Condition": {"StringEquals": {"aws:PrincipalOrgID": "o-abc"}}}]})
}

resource "aws_sns_topic_policy" "c111" {
  policy = jsonencode({"Version": "2012-10-17", "Statement": [{"Effect": "Allow", "Principal": "*", "Action": "s3:GetObject", "Condition": {"StringLike": {"aws:SourceArn": "*"}}}]})
}

resource "aws_sns_topic_policy" "c112" {
  policy = jsonencode({"Version": "2012-10-17", "Statement": [{"Effect": "Allow", "Principal": "*", "Action": "s3:GetObject", "Condition": {"ArnLike": {"aws:SourceArn": "arn:aws:s3:::b"}}}]})
}

resource "aws_sns_topic_policy" "c113" {
  policy = jsonencode({"Version": "2012-10-17", "Statement": [{"Effect": "Allow", "Principal": "*", "Action": "s3:GetObject", "Condition": {"ArnEquals": {"aws:PrincipalArn": "arn:aws:iam::*:role/x"}}}]})
}

resource "aws_sns_topic_policy" "c114" {
  policy = jsonencode({"Version": "2012-10-17", "Statement": [{"Effect": "Allow", "Principal": "*", "Action": "s3:GetObject", "Condition": {"Bool": {"aws:SecureTransport": "true"}}}]})
}

resource "aws_sns_topic_policy" "c115" {
  policy = jsonencode({"Version": "2012-10-17", "Statement": [{"Effect": "Allow", "Principal": "*", "Action": "s3:GetObject", "Condition": {"IpAddress": {"aws:SourceIp": "0.0.0.0/0"}}}]})
}

resource "aws_sns_topic_policy" "c116" {
  policy = jsonencode({"Version": "2012-10-17", "Statement": [{"Effect": "Allow", "Principal": "*", "Action": "s3:GetObject", "Condition": {"StringLike": {"aws:userid": "AIDA:*"}}}]})
}

resource "aws_sns_topic_policy" "c117" {
  policy = jsonencode({"Version": "2012-10-17", "Statement": [{"Effect": "Allow", "Principal": {"Service": "s3.amazonaws.com"}, "Action": "sns:Publish"}]})
}

resource "aws_sns_topic_policy" "c118" {
  policy = jsonencode({"Version": "2012-10-17", "Statement": [{"Principal": "*", "Action": "s3:GetObject"}]})
}

resource "aws_sns_topic_policy" "c119" {
  policy = jsonencode({"Version": "2012-10-17", "Statement": [{"Effect": "Deny", "Principal": "*", "Action": "s3:*", "Resource": "*"}]})
}

resource "aws_sns_topic_policy" "c120" {
  policy = jsonencode({"Version": "2012-10-17", "Statement": [{"Effect": "Deny", "Principal": {"AWS": "*"}, "Action": ["s3:PutBucketPolicy"], "Resource": "*"}]})
}

resource "aws_sns_topic_policy" "c121" {
  policy = jsonencode({"Version": "2012-10-17", "Statement": [{"Effect": "Deny", "Principal": "*", "Action": "s3:GetObject", "Resource": "*"}]})
}

resource "aws_sns_topic_policy" "c122" {
  policy = <<EOF
  {"Version": "2012-10-17", "Statement": [{"Effect": "Allow", "Principal": "*", "Action": "sqs:SendMessage", "Resource": "*"}]}
  EOF
}

resource "aws_sns_topic_policy" "c123" {
  policy = <<EOF
  {"Version": "2012-10-17", "Statement": [{"Effect": "Allow", "Principal": {"AWS": "*"}, "Action": ["s3:GetObject"], "Resource": "*"}]}
  EOF
}

resource "aws_sns_topic_policy" "c124" {
  policy = <<EOF
  {"Version": "2012-10-17", "Statement": [{"Effect": "Allow", "Principal": {"AWS": ["*"]}, "Action": "s3:GetObject", "Resource": "*"}]}
  EOF
}

resource "aws_sns_topic_policy" "c125" {
  policy = <<EOF
  {"Version": "2012-10-17", "Statement": [{"Effect": "Allow", "Principal": {"AWS": "arn:aws:iam::123456789012:root"}, "Action": "s3:GetObject", "Resource": "*"}]}
  EOF
}

resource "aws_sns_topic_policy" "c126" {
}

resource "aws_sns_topic_policy" "c127" {
  policy = var.unset
}

resource "aws_sns_topic_policy" "c128" {
  policy = ""
}

resource "aws_sns_topic_policy" "c129" {
  policy = "not json"
}

resource "aws_sns_topic_policy" "c130" {
  policy = data.aws_iam_policy_document.x.json
}

resource "aws_s3_bucket" "c131" {
  policy = jsonencode({"Version": "2012-10-17", "Statement": [{"Effect": "Allow", "Principal": "*", "Action": "sqs:SendMessage", "Resource": "*"}]})
}

resource "aws_s3_bucket" "c132" {
  policy = jsonencode({"Version": "2012-10-17", "Statement": [{"Effect": "Allow", "Principal": {"AWS": "*"}, "Action": ["s3:GetObject"], "Resource": "*"}]})
}

resource "aws_s3_bucket" "c133" {
  policy = jsonencode({"Version": "2012-10-17", "Statement": [{"Effect": "Allow", "Principal": {"AWS": ["*"]}, "Action": "s3:GetObject", "Resource": "*"}]})
}

resource "aws_s3_bucket" "c134" {
  policy = jsonencode({"Version": "2012-10-17", "Statement": [{"Effect": "Allow", "Principal": {"AWS": "arn:aws:iam::123456789012:root"}, "Action": "s3:GetObject", "Resource": "*"}]})
}

resource "aws_s3_bucket" "c135" {
  policy = jsonencode({"Version": "2012-10-17", "Statement": [{"Effect": "Deny", "Principal": "*", "Action": "s3:*", "Resource": "*"}]})
}

resource "aws_s3_bucket" "c136" {
  policy = jsonencode({"Version": "2012-10-17", "Statement": [{"Effect": "Allow", "Principal": "*", "Action": "s3:GetObject", "Condition": {"StringEquals": {"aws:PrincipalOrgID": "o-abc"}}}]})
}

resource "aws_s3_bucket" "c137" {
  policy = <<EOF
  {"Version": "2012-10-17", "Statement": [{"Effect": "Allow", "Principal": "*", "Action": "sqs:SendMessage", "Resource": "*"}]}
  EOF
}

resource "aws_s3_bucket" "c138" {
  policy = <<EOF
  {"Version": "2012-10-17", "Statement": [{"Effect": "Allow", "Principal": {"AWS": "*"}, "Action": ["s3:GetObject"], "Resource": "*"}]}
  EOF
}

resource "aws_s3_bucket" "c139" {
  policy = <<EOF
  {"Version": "2012-10-17", "Statement": [{"Effect": "Allow", "Principal": {"AWS": ["*"]}, "Action": "s3:GetObject", "Resource": "*"}]}
  EOF
}

resource "aws_s3_bucket" "c140" {
  policy = <<EOF
  {"Version": "2012-10-17", "Statement": [{"Effect": "Allow", "Principal": {"AWS": "arn:aws:iam::123456789012:root"}, "Action": "s3:GetObject", "Resource": "*"}]}
  EOF
}

resource "aws_s3_bucket" "c141" {
}

resource "aws_s3_bucket" "c142" {
  policy = var.unset
}

resource "aws_sqs_queue" "c143" {
  policy = jsonencode({"Version": "2012-10-17", "Statement": [{"Effect": "Allow", "Principal": "*", "Action": "sqs:SendMessage", "Resource": "*"}]})
}

resource "aws_sqs_queue" "c144" {
  policy = jsonencode({"Version": "2012-10-17", "Statement": [{"Effect": "Allow", "Principal": {"AWS": "*"}, "Action": ["s3:GetObject"], "Resource": "*"}]})
}

resource "aws_sqs_queue" "c145" {
  policy = jsonencode({"Version": "2012-10-17", "Statement": [{"Effect": "Allow", "Principal": {"AWS": ["*"]}, "Action": "s3:GetObject", "Resource": "*"}]})
}

resource "aws_sqs_queue" "c146" {
  policy = jsonencode({"Version": "2012-10-17", "Statement": [{"Effect": "Allow", "Principal": {"AWS": "arn:aws:iam::123456789012:root"}, "Action": "s3:GetObject", "Resource": "*"}]})
}

resource "aws_sqs_queue" "c147" {
  policy = <<EOF
  {"Version": "2012-10-17", "Statement": [{"Effect": "Allow", "Principal": "*", "Action": "sqs:SendMessage", "Resource": "*"}]}
  EOF
}

resource "aws_sqs_queue" "c148" {
  policy = <<EOF
  {"Version": "2012-10-17", "Statement": [{"Effect": "Allow", "Principal": {"AWS": "*"}, "Action": ["s3:GetObject"], "Resource": "*"}]}
  EOF
}

resource "aws_sqs_queue" "c149" {
  policy = <<EOF
  {"Version": "2012-10-17", "Statement": [{"Effect": "Allow", "Principal": {"AWS": ["*"]}, "Action": "s3:GetObject", "Resource": "*"}]}
  EOF
}

resource "aws_sqs_queue" "c150" {
  policy = <<EOF
  {"Version": "2012-10-17", "Statement": [{"Effect": "Allow", "Principal": {"AWS": "arn:aws:iam::123456789012:root"}, "Action": "s3:GetObject", "Resource": "*"}]}
  EOF
}

resource "aws_sqs_queue" "c151" {
}

resource "aws_sqs_queue" "c152" {
  policy = var.unset
}

resource "aws_glacier_vault" "c153" {
  access_policy = jsonencode({"Version": "2012-10-17", "Statement": [{"Effect": "Allow", "Principal": "*", "Action": "sqs:SendMessage", "Resource": "*"}]})
}

resource "aws_glacier_vault" "c154" {
  access_policy = jsonencode({"Version": "2012-10-17", "Statement": [{"Effect": "Allow", "Principal": {"AWS": "*"}, "Action": ["s3:GetObject"], "Resource": "*"}]})
}

resource "aws_glacier_vault" "c155" {
  access_policy = jsonencode({"Version": "2012-10-17", "Statement": [{"Effect": "Allow", "Principal": {"AWS": ["*"]}, "Action": "s3:GetObject", "Resource": "*"}]})
}

resource "aws_glacier_vault" "c156" {
  access_policy = jsonencode({"Version": "2012-10-17", "Statement": [{"Effect": "Allow", "Principal": {"AWS": "arn:aws:iam::123456789012:root"}, "Action": "s3:GetObject", "Resource": "*"}]})
}

resource "aws_glacier_vault" "c157" {
  access_policy = jsonencode({"Version": "2012-10-17", "Statement": [{"Effect": "Deny", "Principal": "*", "Action": "s3:*", "Resource": "*"}]})
}

resource "aws_glacier_vault" "c158" {
  access_policy = jsonencode({"Version": "2012-10-17", "Statement": [{"Effect": "Allow", "Principal": "*", "Action": "s3:GetObject", "Condition": {"StringEquals": {"aws:PrincipalOrgID": "o-abc"}}}]})
}

resource "aws_glacier_vault" "c159" {
  access_policy = jsonencode({"Version": "2012-10-17", "Statement": [{"Effect": "Allow", "Principal": "*", "Action": "s3:GetObject", "Condition": {"StringLike": {"aws:SourceArn": "*"}}}]})
}

resource "aws_glacier_vault" "c160" {
  access_policy = jsonencode({"Version": "2012-10-17", "Statement": [{"Effect": "Allow", "Principal": "*", "Action": "s3:GetObject", "Condition": {"ArnLike": {"aws:SourceArn": "arn:aws:s3:::b"}}}]})
}

resource "aws_glacier_vault" "c161" {
  access_policy = <<EOF
  {"Version": "2012-10-17", "Statement": [{"Effect": "Allow", "Principal": "*", "Action": "sqs:SendMessage", "Resource": "*"}]}
  EOF
}

resource "aws_glacier_vault" "c162" {
  access_policy = <<EOF
  {"Version": "2012-10-17", "Statement": [{"Effect": "Allow", "Principal": {"AWS": "*"}, "Action": ["s3:GetObject"], "Resource": "*"}]}
  EOF
}

resource "aws_glacier_vault" "c163" {
  access_policy = <<EOF
  {"Version": "2012-10-17", "Statement": [{"Effect": "Allow", "Principal": {"AWS": ["*"]}, "Action": "s3:GetObject", "Resource": "*"}]}
  EOF
}

resource "aws_glacier_vault" "c164" {
  access_policy = <<EOF
  {"Version": "2012-10-17", "Statement": [{"Effect": "Allow", "Principal": {"AWS": "arn:aws:iam::123456789012:root"}, "Action": "s3:GetObject", "Resource": "*"}]}
  EOF
}

resource "aws_glacier_vault" "c165" {
}

resource "aws_glacier_vault" "c166" {
  access_policy = var.unset
}

resource "aws_glacier_vault" "c167" {
  access_policy = "data.json"
}

resource "aws_glacier_vault" "c168" {
  access_policy = "x"
}

resource "aws_iam_policy" "c169" {
  policy = jsonencode({"Version": "2012-10-17", "Statement": [{"Effect": "Allow", "Action": "*", "Resource": "*"}]})
}

resource "aws_iam_policy" "c170" {
  policy = jsonencode({"Version": "2012-10-17", "Statement": [{"Effect": "Allow", "Action": ["*"], "Resource": ["*"]}]})
}

resource "aws_iam_policy" "c171" {
  policy = jsonencode({"Version": "2012-10-17", "Statement": [{"Effect": "Allow", "Action": "*", "Resource": "arn:x"}]})
}

resource "aws_iam_policy" "c172" {
  policy = jsonencode({"Version": "2012-10-17", "Statement": [{"Action": ["*"], "Resource": "*"}]})
}

resource "aws_iam_policy" "c173" {
  policy = jsonencode({"Version": "2012-10-17", "Statement": [{"Effect": "Deny", "Action": "*", "Resource": "*"}]})
}

resource "aws_iam_policy" "c174" {
  policy = jsonencode({"Version": "2012-10-17", "Statement": [{"Effect": "Allow", "Action": "s3:GetObject", "Resource": "*"}]})
}

resource "aws_iam_policy" "c175" {
  policy = <<EOF
  {"Version": "2012-10-17", "Statement": [{"Effect": "Allow", "Action": "*", "Resource": "*"}]}
  EOF
}

resource "aws_iam_policy" "c176" {
  policy = <<EOF
  {"Version": "2012-10-17", "Statement": [{"Effect": "Allow", "Action": ["*"], "Resource": ["*"]}]}
  EOF
}

resource "aws_iam_policy" "c177" {
  policy = <<EOF
  {"Version": "2012-10-17", "Statement": [{"Effect": "Allow", "Action": "*", "Resource": "arn:x"}]}
  EOF
}

resource "aws_iam_policy" "c178" {
  policy = <<EOF
  {"Version": "2012-10-17", "Statement": [{"Action": ["*"], "Resource": "*"}]}
  EOF
}

resource "aws_iam_policy" "c179" {
}

resource "aws_iam_policy" "c180" {
  policy = var.unset
}

resource "aws_iam_role_policy" "c181" {
  policy = jsonencode({"Version": "2012-10-17", "Statement": [{"Effect": "Allow", "Action": "*", "Resource": "*"}]})
}

resource "aws_iam_role_policy" "c182" {
  policy = jsonencode({"Version": "2012-10-17", "Statement": [{"Effect": "Allow", "Action": ["*"], "Resource": ["*"]}]})
}

resource "aws_iam_role_policy" "c183" {
  policy = jsonencode({"Version": "2012-10-17", "Statement": [{"Effect": "Allow", "Action": "*", "Resource": "arn:x"}]})
}

resource "aws_iam_role_policy" "c184" {
  policy = jsonencode({"Version": "2012-10-17", "Statement": [{"Action": ["*"], "Resource": "*"}]})
}

resource "aws_iam_role_policy" "c185" {
  policy = jsonencode({"Version": "2012-10-17", "Statement": [{"Effect": "Deny", "Action": "*", "Resource": "*"}]})
}

resource "aws_iam_role_policy" "c186" {
  policy = jsonencode({"Version": "2012-10-17", "Statement": [{"Effect": "Allow", "Action": "s3:GetObject", "Resource": "*"}]})
}

resource "aws_iam_role_policy" "c187" {
  policy = <<EOF
  {"Version": "2012-10-17", "Statement": [{"Effect": "Allow", "Action": "*", "Resource": "*"}]}
  EOF
}

resource "aws_iam_role_policy" "c188" {
  policy = <<EOF
  {"Version": "2012-10-17", "Statement": [{"Effect": "Allow", "Action": ["*"], "Resource": ["*"]}]}
  EOF
}

resource "aws_iam_role_policy" "c189" {
  policy = <<EOF
  {"Version": "2012-10-17", "Statement": [{"Effect": "Allow", "Action": "*", "Resource": "arn:x"}]}
  EOF
}

resource "aws_iam_role_policy" "c190" {
  policy = <<EOF
  {"Version": "2012-10-17", "Statement": [{"Action": ["*"], "Resource": "*"}]}
  EOF
}

resource "aws_iam_role_policy" "c191" {
}

resource "aws_iam_role_policy" "c192" {
  policy = var.unset
}

resource "aws_ssoadmin_permission_set_inline_policy" "c193" {
  inline_policy = jsonencode({"Version": "2012-10-17", "Statement": [{"Effect": "Allow", "Action": "*", "Resource": "*"}]})
}

resource "aws_ssoadmin_permission_set_inline_policy" "c194" {
  inline_policy = jsonencode({"Version": "2012-10-17", "Statement": [{"Effect": "Allow", "Action": ["*"], "Resource": ["*"]}]})
}

resource "aws_ssoadmin_permission_set_inline_policy" "c195" {
  inline_policy = jsonencode({"Version": "2012-10-17", "Statement": [{"Effect": "Allow", "Action": "*", "Resource": "arn:x"}]})
}

resource "aws_ssoadmin_permission_set_inline_policy" "c196" {
  inline_policy = jsonencode({"Version": "2012-10-17", "Statement": [{"Action": ["*"], "Resource": "*"}]})
}

resource "aws_ssoadmin_permission_set_inline_policy" "c197" {
  inline_policy = jsonencode({"Version": "2012-10-17", "Statement": [{"Effect": "Deny", "Action": "*", "Resource": "*"}]})
}

resource "aws_ssoadmin_permission_set_inline_policy" "c198" {
  inline_policy = jsonencode({"Version": "2012-10-17", "Statement": [{"Effect": "Allow", "Action": "s3:GetObject", "Resource": "*"}]})
}

resource "aws_ssoadmin_permission_set_inline_policy" "c199" {
  inline_policy = <<EOF
  {"Version": "2012-10-17", "Statement": [{"Effect": "Allow", "Action": "*", "Resource": "*"}]}
  EOF
}

resource "aws_ssoadmin_permission_set_inline_policy" "c200" {
  inline_policy = <<EOF
  {"Version": "2012-10-17", "Statement": [{"Effect": "Allow", "Action": ["*"], "Resource": ["*"]}]}
  EOF
}

resource "aws_ssoadmin_permission_set_inline_policy" "c201" {
  inline_policy = <<EOF
  {"Version": "2012-10-17", "Statement": [{"Effect": "Allow", "Action": "*", "Resource": "arn:x"}]}
  EOF
}

resource "aws_ssoadmin_permission_set_inline_policy" "c202" {
  inline_policy = <<EOF
  {"Version": "2012-10-17", "Statement": [{"Action": ["*"], "Resource": "*"}]}
  EOF
}

resource "aws_ssoadmin_permission_set_inline_policy" "c203" {
}

resource "aws_ssoadmin_permission_set_inline_policy" "c204" {
  inline_policy = var.unset
}

resource "aws_ssm_document" "c205" {
  document_type = "Session"
  content = jsonencode({"inputs": {}})
}

resource "aws_ssm_document" "c206" {
  document_type = "Session"
  content = jsonencode({"inputs": {"kmsKeyId": "k"}})
}

resource "aws_ssm_document" "c207" {
  document_type = "Session"
  content = jsonencode({"inputs": {"s3BucketName": "b", "s3EncryptionEnabled": true}})
}

resource "aws_ssm_document" "c208" {
  document_type = "Session"
  content = jsonencode({"inputs": {"cloudWatchLogGroupName": "g", "cloudWatchEncryptionEnabled": false}})
}

resource "aws_ssm_document" "c209" {
  document_type = "Session"
  content = jsonencode({"other": 1})
}

resource "aws_ssm_document" "c210" {
  document_type = "Session"
  content = <<EOF
  {"inputs": {}}
  EOF
}

resource "aws_ssm_document" "c211" {
  document_type = "Session"
  content = <<EOF
  {"inputs": {"kmsKeyId": "k"}}
  EOF
}

resource "aws_ssm_document" "c212" {
  document_type = "Session"
  content = <<EOF
  {"inputs": {"s3BucketName": "b", "s3EncryptionEnabled": true}}
  EOF
}

resource "aws_ssm_document" "c213" {
  document_type = "Session"
  content = <<EOF
  {"inputs": {"cloudWatchLogGroupName": "g", "cloudWatchEncryptionEnabled": false}}
  EOF
}

resource "aws_ssm_document" "c214" {
  document_type = "Session"
  content = <<EOF
  {"other": 1}
  EOF
}

resource "aws_ssm_document" "c215" {
  document_type = "Session"
  content = var.unset
}

resource "aws_ssm_document" "c216" {
  document_type = "Session"
  content = "x"
}

resource "aws_ssm_document" "c217" {
  document_type = "Command"
  content = "{}"
}

resource "aws_ssm_document" "c218" {
}

resource "aws_ssm_document" "c219" {
  document_type = "Session"
  document_format = "JSON"
  content = jsonencode({"inputs": {}})
}

resource "aws_ecs_task_definition" "c220" {
  container_definitions = jsonencode([{"name": "a"}])
}

resource "aws_ecs_task_definition" "c221" {
  container_definitions = jsonencode([{"name": "a", "privilege": true}])
}

resource "aws_ecs_task_definition" "c222" {
  container_definitions = jsonencode([{"name": "a", "pidMode": "host"}])
}

resource "aws_ecs_task_definition" "c223" {
  container_definitions = jsonencode([{"name": "a", "readonlyRootFilesystem": true}])
}

resource "aws_ecs_task_definition" "c224" {
  container_definitions = jsonencode([{"name": "a", "readonlyRootFilesystem": false}])
}

resource "aws_ecs_task_definition" "c225" {
  container_definitions = jsonencode([{"readonlyRootFilesystem": true}, {"name": "b"}])
}

resource "aws_ecs_task_definition" "c226" {
  container_definitions = jsonencode([])
}

resource "aws_ecs_task_definition" "c227" {
  container_definitions = <<EOF
  [{"name": "a"}]
  EOF
}

resource "aws_ecs_task_definition" "c228" {
  container_definitions = <<EOF
  [{"name": "a", "privilege": true}]
  EOF
}

resource "aws_ecs_task_definition" "c229" {
  container_definitions = <<EOF
  [{"name": "a", "pidMode": "host"}]
  EOF
}

resource "aws_ecs_task_definition" "c230" {
  container_definitions = <<EOF
  [{"name": "a", "readonlyRootFilesystem": true}]
  EOF
}

resource "aws_ecs_task_definition" "c231" {
  container_definitions = <<EOF
  [{"name": "a", "readonlyRootFilesystem": false}]
  EOF
}

resource "aws_ecs_task_definition" "c232" {
}

resource "aws_ecs_task_definition" "c233" {
  container_definitions = var.unset
}

resource "aws_ecs_task_definition" "c234" {
  container_definitions = file("x.json")
}

resource "aws_batch_job_definition" "c235" {
  container_properties = jsonencode({"image": "a"})
}

resource "aws_batch_job_definition" "c236" {
  container_properties = jsonencode({"privileged": true})
}

resource "aws_batch_job_definition" "c237" {
  container_properties = jsonencode({"privileged": false})
}

resource "aws_batch_job_definition" "c238" {
  container_properties = <<EOF
  {"image": "a"}
  EOF
}

resource "aws_batch_job_definition" "c239" {
  container_properties = <<EOF
  {"privileged": true}
  EOF
}

resource "aws_batch_job_definition" "c240" {
  container_properties = <<EOF
  {"privileged": false}
  EOF
}

resource "aws_batch_job_definition" "c241" {
}

resource "aws_batch_job_definition" "c242" {
  container_properties = var.unset
}

resource "aws_batch_job_definition" "c243" {
  container_properties = "x"
}

resource "aws_emr_security_configuration" "c244" {
  configuration = jsonencode({"EncryptionConfiguration": {"EnableAtRestEncryption": true, "EnableInTransitEncryption": true, "AtRestEncryptionConfiguration": {"LocalDiskEncryptionConfiguration": {"EncryptionKeyProviderType": "AwsKms", "EnableEbsEncryption": true}, "S3EncryptionConfiguration": {"EncryptionMode": "SSE-KMS"}}}})
}

resource "aws_emr_security_configuration" "c245" {
  configuration = jsonencode({"EncryptionConfiguration": {"EnableAtRestEncryption": true, "EnableInTransitEncryption": false, "AtRestEncryptionConfiguration": {"LocalDiskEncryptionConfiguration": {"EncryptionKeyProviderType": "AwsKms"}, "S3EncryptionConfiguration": {"EncryptionMode": "SSE-S3"}}}})
}

resource "aws_emr_security_configuration" "c246" {
  configuration = jsonencode({"EncryptionConfiguration": {"EnableAtRestEncryption": false, "EnableInTransitEncryption": true, "AtRestEncryptionConfiguration": {"LocalDiskEncryptionConfiguration": {"EncryptionKeyProviderType": "AwsKms", "EnableEbsEncryption": true}, "S3EncryptionConfiguration": {"EncryptionMode": "SSE-KMS"}}}})
}

resource "aws_emr_security_configuration" "c247" {
  configuration = jsonencode({"EncryptionConfiguration": {"EnableAtRestEncryption": true, "EnableInTransitEncryption": true}})
}

resource "aws_emr_security_configuration" "c248" {
  configuration = jsonencode({})
}

resource "aws_emr_security_configuration" "c249" {
  configuration = <<EOF
  {"EncryptionConfiguration": {"EnableAtRestEncryption": true, "EnableInTransitEncryption": true, "AtRestEncryptionConfiguration": {"LocalDiskEncryptionConfiguration": {"EncryptionKeyProviderType": "AwsKms", "EnableEbsEncryption": true}, "S3EncryptionConfiguration": {"EncryptionMode": "SSE-KMS"}}}}
  EOF
}

resource "aws_emr_security_configuration" "c250" {
  configuration = <<EOF
  {"EncryptionConfiguration": {"EnableAtRestEncryption": true, "EnableInTransitEncryption": false, "AtRestEncryptionConfiguration": {"LocalDiskEncryptionConfiguration": {"EncryptionKeyProviderType": "AwsKms"}, "S3EncryptionConfiguration": {"EncryptionMode": "SSE-S3"}}}}
  EOF
}

resource "aws_emr_security_configuration" "c251" {
  configuration = <<EOF
  {"EncryptionConfiguration": {"EnableAtRestEncryption": false, "EnableInTransitEncryption": true, "AtRestEncryptionConfiguration": {"LocalDiskEncryptionConfiguration": {"EncryptionKeyProviderType": "AwsKms", "EnableEbsEncryption": true}, "S3EncryptionConfiguration": {"EncryptionMode": "SSE-KMS"}}}}
  EOF
}

resource "aws_emr_security_configuration" "c252" {
  configuration = <<EOF
  {"EncryptionConfiguration": {"EnableAtRestEncryption": true, "EnableInTransitEncryption": true}}
  EOF
}

resource "aws_emr_security_configuration" "c253" {
  configuration = <<EOF
  {}
  EOF
}

resource "aws_emr_security_configuration" "c254" {
}

resource "aws_emr_security_configuration" "c255" {
  configuration = var.unset
}

resource "aws_emr_security_configuration" "c256" {
  configuration = "x"
}

resource "aws_wafv2_web_acl" "c257" {
}

resource "aws_wafv2_web_acl" "c258" {
  rule {
  }
}

resource "aws_wafv2_web_acl" "c259" {
  rule {
  name = "r"
  action {
  block {
  }
  }
  }
}

resource "aws_wafv2_web_acl" "c260" {
  rule {
  name = "r"
  action {
  }
  }
}

resource "aws_wafv2_web_acl" "c261" {
  rules {
  }
}

resource "aws_wafv2_web_acl" "c262" {
  rules {
  type = "R"
  }
}

resource "aws_wafv2_web_acl" "c263" {
  rule {
  name = "r"
  override_action {
  none {
  }
  }
  statement {
  managed_rule_group_statement {
  name = "AWSManagedRulesKnownBadInputsRuleSet"
  }
  }
  }
}

resource "aws_wafv2_web_acl" "c264" {
  rule {
  name = "r"
  override_action {
  count {
  }
  }
  statement {
  managed_rule_group_statement {
  name = "AWSManagedRulesKnownBadInputsRuleSet"
  }
  }
  }
}

resource "aws_wafv2_web_acl" "c265" {
  rule {
  name = "r"
  statement {
  managed_rule_group_statement {
  name = "AWSManagedRulesKnownBadInputsRuleSet"
  excluded_rule {
  name = "Log4JRCE"
  }
  }
  }
  }
}

resource "aws_wafv2_web_acl" "c266" {
  rule {
  name = "r"
  statement {
  managed_rule_group_statement {
  name = "Other"
  }
  }
  }
}

resource "aws_wafv2_web_acl" "c267" {
  rule {
  name = "r"
  statement {
  geo_match_statement {
  }
  }
  }
}

resource "aws_wafv2_web_acl" "c268" {
  activated_rule {
  rule_id = "x"
  }
}

resource "aws_wafv2_web_acl" "c269" {
  activated_rule {
  action {
  type = "BLOCK"
  }
  }
}

resource "aws_waf_web_acl" "c270" {
}

resource "aws_waf_web_acl" "c271" {
  rule {
  }
}

resource "aws_waf_web_acl" "c272" {
  rule {
  name = "r"
  action {
  block {
  }
  }
  }
}

resource "aws_waf_web_acl" "c273" {
  rule {
  name = "r"
  action {
  }
  }
}

resource "aws_waf_web_acl" "c274" {
  rules {
  }
}

resource "aws_waf_web_acl" "c275" {
  rules {
  type = "R"
  }
}

resource "aws_waf_web_acl" "c276" {
  rule {
  name = "r"
  override_action {
  none {
  }
  }
  statement {
  managed_rule_group_statement {
  name = "AWSManagedRulesKnownBadInputsRuleSet"
  }
  }
  }
}

resource "aws_waf_web_acl" "c277" {
  rule {
  name = "r"
  override_action {
  count {
  }
  }
  statement {
  managed_rule_group_statement {
  name = "AWSManagedRulesKnownBadInputsRuleSet"
  }
  }
  }
}

resource "aws_waf_web_acl" "c278" {
  rule {
  name = "r"
  statement {
  managed_rule_group_statement {
  name = "AWSManagedRulesKnownBadInputsRuleSet"
  excluded_rule {
  name = "Log4JRCE"
  }
  }
  }
  }
}

resource "aws_waf_web_acl" "c279" {
  rule {
  name = "r"
  statement {
  managed_rule_group_statement {
  name = "Other"
  }
  }
  }
}

resource "aws_waf_web_acl" "c280" {
  rule {
  name = "r"
  statement {
  geo_match_statement {
  }
  }
  }
}

resource "aws_waf_web_acl" "c281" {
  activated_rule {
  rule_id = "x"
  }
}

resource "aws_waf_web_acl" "c282" {
  activated_rule {
  action {
  type = "BLOCK"
  }
  }
}

resource "aws_waf_rule_group" "c283" {
}

resource "aws_waf_rule_group" "c284" {
  rule {
  }
}

resource "aws_waf_rule_group" "c285" {
  rule {
  name = "r"
  action {
  block {
  }
  }
  }
}

resource "aws_waf_rule_group" "c286" {
  rule {
  name = "r"
  action {
  }
  }
}

resource "aws_waf_rule_group" "c287" {
  rules {
  }
}

resource "aws_waf_rule_group" "c288" {
  rules {
  type = "R"
  }
}

resource "aws_waf_rule_group" "c289" {
  rule {
  name = "r"
  override_action {
  none {
  }
  }
  statement {
  managed_rule_group_statement {
  name = "AWSManagedRulesKnownBadInputsRuleSet"
  }
  }
  }
}

resource "aws_waf_rule_group" "c290" {
  rule {
  name = "r"
  override_action {
  count {
  }
  }
  statement {
  managed_rule_group_statement {
  name = "AWSManagedRulesKnownBadInputsRuleSet"
  }
  }
  }
}

resource "aws_waf_rule_group" "c291" {
  rule {
  name = "r"
  statement {
  managed_rule_group_statement {
  name = "AWSManagedRulesKnownBadInputsRuleSet"
  excluded_rule {
  name = "Log4JRCE"
  }
  }
  }
  }
}

resource "aws_waf_rule_group" "c292" {
  rule {
  name = "r"
  statement {
  managed_rule_group_statement {
  name = "Other"
  }
  }
  }
}

resource "aws_waf_rule_group" "c293" {
  rule {
  name = "r"
  statement {
  geo_match_statement {
  }
  }
  }
}

resource "aws_waf_rule_group" "c294" {
  activated_rule {
  rule_id = "x"
  }
}

resource "aws_waf_rule_group" "c295" {
  activated_rule {
  action {
  type = "BLOCK"
  }
  }
}
