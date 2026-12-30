resource "aws_sqs_queue" "inner" {
  name                    = "inner"
  sqs_managed_sse_enabled = true
}
