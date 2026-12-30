resource "aws_sqs_queue" "open" {
  name = "open"
}

resource "aws_sqs_queue" "accepted" {
  #checkov:skip=CKV_AWS_27: holds nothing sensitive
  name = "accepted"
}

resource "aws_cloudwatch_log_group" "short" {
  retention_in_days = var.days
}

module "queue" {
  source = "./modules/queue"
}
