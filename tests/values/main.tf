variable "unset" {}
variable "yes" {
  default = true
}

resource "aws_kms_key" "c1" {
}

resource "aws_kms_key" "c2" {
  enable_key_rotation = true
}

resource "aws_kms_key" "c3" {
  enable_key_rotation = false
}

resource "aws_kms_key" "c4" {
  enable_key_rotation = "true"
}

resource "aws_kms_key" "c5" {
  enable_key_rotation = var.unset
}

resource "aws_kms_key" "c6" {
  enable_key_rotation = var.yes
}

resource "aws_kms_key" "c7" {
  customer_master_key_spec = "RSA_2048"
}

resource "aws_kms_key" "c8" {
  customer_master_key_spec = "HMAC_256"
  enable_key_rotation = true
}

resource "aws_kms_key" "c9" {
  customer_master_key_spec = "SYMMETRIC_DEFAULT"
}

resource "aws_kms_key" "c10" {
  customer_master_key_spec = var.unset
}

resource "aws_iam_account_password_policy" "c11" {
}

resource "aws_iam_account_password_policy" "c12" {
  max_password_age = 90
  minimum_password_length = 14
  password_reuse_prevention = 24
}

resource "aws_iam_account_password_policy" "c13" {
  max_password_age = 91
  minimum_password_length = 13
  password_reuse_prevention = 23
}

resource "aws_iam_account_password_policy" "c14" {
  max_password_age = 0
  minimum_password_length = 0
  password_reuse_prevention = 0
}

resource "aws_iam_account_password_policy" "c15" {
  max_password_age = "60"
  minimum_password_length = "8"
  password_reuse_prevention = "30"
}

resource "aws_iam_account_password_policy" "c16" {
  max_password_age = var.unset
  minimum_password_length = var.unset
  password_reuse_prevention = var.unset
}

resource "aws_iam_account_password_policy" "c17" {
  max_password_age = "soon"
  minimum_password_length = "long"
  password_reuse_prevention = "many"
}

resource "aws_dynamodb_table" "c18" {
  point_in_time_recovery {
  enabled = true
  }
}

resource "aws_dynamodb_table" "c19" {
  point_in_time_recovery {
  enabled = "true"
  }
}

resource "aws_dynamodb_table" "c20" {
  point_in_time_recovery {
  enabled = false
  }
}

resource "aws_dynamodb_table" "c21" {
  point_in_time_recovery {
  }
}

resource "aws_dynamodb_table" "c22" {
}

resource "aws_dynamodb_table" "c23" {
  point_in_time_recovery {
  enabled = var.unset
  }
}

resource "aws_iam_user_policy" "c24" {
  user = "bob"
}

resource "aws_iam_user_policy" "c25" {
  user = var.unset
}

resource "aws_iam_user_policy" "c26" {
  name = "x"
}

resource "aws_iam_policy_attachment" "c27" {
  users = ["a"]
}

resource "aws_iam_policy_attachment" "c28" {
  users = []
}

resource "aws_iam_policy_attachment" "c29" {
  roles = ["a"]
}

resource "aws_iam_user_policy_attachment" "c30" {
  user = "bob"
}

resource "aws_iam_user_policy_attachment" "c31" {
  policy_arn = "x"
}

resource "aws_lambda_function" "c32" {
}

resource "aws_lambda_function" "c33" {
  tracing_config {
  mode = "Active"
  }
  reserved_concurrent_executions = 10
}

resource "aws_lambda_function" "c34" {
  tracing_config {
  mode = "PassThrough"
  }
  reserved_concurrent_executions = -1
}

resource "aws_lambda_function" "c35" {
  tracing_config {
  mode = "Off"
  }
  reserved_concurrent_executions = 0
}

resource "aws_lambda_function" "c36" {
  tracing_config {
  mode = var.unset
  }
  reserved_concurrent_executions = var.unset
}

resource "aws_lambda_function" "c37" {
  reserved_concurrent_executions = "-1"
}

resource "aws_lb" "c38" {
}

resource "aws_lb" "c39" {
  access_logs {
  bucket = "b"
  enabled = true
  }
  drop_invalid_header_fields = true
  enable_cross_zone_load_balancing = true
}

resource "aws_lb" "c40" {
  access_logs {
  bucket = "b"
  }
  drop_invalid_header_fields = false
  load_balancer_type = "application"
}

resource "aws_lb" "c41" {
  load_balancer_type = "network"
}

resource "aws_lb" "c42" {
  load_balancer_type = "gateway"
}

resource "aws_lb" "c43" {
  load_balancer_type = "network"
  enable_cross_zone_load_balancing = true
}

resource "aws_lb" "c44" {
  access_logs {
  enabled = var.unset
  }
  load_balancer_type = var.unset
}

resource "aws_alb" "c45" {
}

resource "aws_elasticache_cluster" "c46" {
}

resource "aws_elasticache_cluster" "c47" {
  engine = "memcached"
}

resource "aws_elasticache_cluster" "c48" {
  engine = "redis"
  snapshot_retention_limit = 0
  auto_minor_version_upgrade = false
}

resource "aws_elasticache_cluster" "c49" {
  snapshot_retention_limit = 5
  auto_minor_version_upgrade = true
}

resource "aws_elasticache_cluster" "c50" {
  snapshot_retention_limit = var.unset
  auto_minor_version_upgrade = var.unset
}

resource "aws_elasticache_cluster" "c51" {
  snapshot_retention_limit = "0"
  auto_minor_version_upgrade = "false"
}

resource "aws_default_vpc" "c52" {
}

resource "aws_elasticache_security_group" "c53" {
}

resource "aws_db_security_group" "c54" {
}

resource "aws_ami_launch_permission" "c55" {
  image_id = "a"
}

resource "aws_iam_user" "c56" {
  name = "a"
}

resource "aws_autoscaling_group" "c57" {
}

resource "aws_autoscaling_group" "c58" {
  tag {
  key = "a"
  }
}

resource "aws_autoscaling_group" "c59" {
  tags = []
}

resource "aws_db_instance" "c60" {
}

resource "aws_db_instance" "c61" {
  engine = "mysql"
}

resource "aws_db_instance" "c62" {
  engine = "postgres"
  iam_database_authentication_enabled = true
}

resource "aws_db_instance" "c63" {
  engine = "mariadb"
}

resource "aws_db_instance" "c64" {
  engine = var.unset
}

resource "aws_db_instance" "c65" {
  engine = "mysql"
  performance_insights_enabled = true
}

resource "aws_db_instance" "c66" {
  performance_insights_enabled = true
  performance_insights_kms_key_id = "k"
}

resource "aws_db_instance" "c67" {
  performance_insights_enabled = var.unset
}

resource "aws_db_instance" "c68" {
  performance_insights_enabled = false
}

resource "aws_rds_cluster_instance" "c69" {
  performance_insights_enabled = true
}

resource "aws_dynamodb_global_table" "c70" {
  name = "a"
}

resource "aws_cloudfront_distribution" "c71" {
}

resource "aws_cloudfront_distribution" "c72" {
  viewer_certificate {
  cloudfront_default_certificate = true
  }
}

resource "aws_cloudfront_distribution" "c73" {
  viewer_certificate {
  minimum_protocol_version = "TLSv1.2_2021"
  }
}

resource "aws_cloudfront_distribution" "c74" {
  viewer_certificate {
  minimum_protocol_version = "TLSv1.1_2016"
  }
}

resource "aws_cloudfront_distribution" "c75" {
  viewer_certificate {
  cloudfront_default_certificate = "true"
  minimum_protocol_version = "TLSv1.2_2021"
  }
}

resource "aws_cloudfront_distribution" "c76" {
  viewer_certificate {
  cloudfront_default_certificate = false
  minimum_protocol_version = var.unset
  }
}

resource "aws_mq_broker" "c77" {
}

resource "aws_mq_broker" "c78" {
  engine_type = "RabbitMQ"
}

resource "aws_mq_broker" "c79" {
  engine_type = "ActiveMQ"
  logs {
  audit = true
  }
}

resource "aws_mq_broker" "c80" {
  logs {
  audit = false
  }
}

resource "aws_mq_broker" "c81" {
  logs {
  audit = var.unset
  }
}

resource "aws_ssm_document" "c82" {
}

resource "aws_ssm_document" "c83" {
  permissions = {
  type = "Share"
  account_ids = "All"
  }
}

resource "aws_ssm_document" "c84" {
  permissions = {
  type = "Share"
  account_ids = "123456789012"
  }
}

resource "aws_ssm_document" "c85" {
  permissions = var.unset
}

resource "aws_api_gateway_method_settings" "c86" {
}

resource "aws_api_gateway_method_settings" "c87" {
  settings {
  caching_enabled = true
  }
}

resource "aws_api_gateway_method_settings" "c88" {
  settings {
  caching_enabled = true
  cache_data_encrypted = true
  }
}

resource "aws_api_gateway_method_settings" "c89" {
  settings {
  caching_enabled = false
  }
}

resource "aws_api_gateway_method_settings" "c90" {
  settings {
  metrics_enabled = true
  }
}

resource "aws_api_gateway_method_settings" "c91" {
  settings {
  caching_enabled = var.unset
  }
}

resource "aws_elb" "c92" {
}

resource "aws_elb" "c93" {
  desync_mitigation_mode = "monitor"
}

resource "aws_elb" "c94" {
  desync_mitigation_mode = "strictest"
}

resource "aws_efs_access_point" "c95" {
}

resource "aws_efs_access_point" "c96" {
  root_directory {
  path = "/"
  }
}

resource "aws_efs_access_point" "c97" {
  root_directory {
  path = "/data"
  }
}

resource "aws_efs_access_point" "c98" {
  root_directory {
  }
}

resource "aws_efs_access_point" "c99" {
  root_directory {
  path = var.unset
  }
}

resource "aws_ec2_transit_gateway" "c100" {
}

resource "aws_ec2_transit_gateway" "c101" {
  auto_accept_shared_attachments = "enable"
}

resource "aws_ec2_transit_gateway" "c102" {
  auto_accept_shared_attachments = "disable"
}

resource "aws_ec2_transit_gateway" "c103" {
  auto_accept_shared_attachments = var.unset
}

resource "aws_ssm_parameter" "c104" {
  type = "String"
}

resource "aws_ssm_parameter" "c105" {
  type = "SecureString"
}

resource "aws_ssm_parameter" "c106" {
  type = "SecureString"
  key_id = "k"
}

resource "aws_ssm_parameter" "c107" {
  type = "SecureString"
  key_id = ""
}

resource "aws_ssm_parameter" "c108" {
  type = var.unset
}

resource "aws_ssm_parameter" "c109" {
  type = "SecureString"
  key_id = var.unset
}

resource "aws_docdb_cluster" "c110" {
}

resource "aws_docdb_cluster" "c111" {
  backup_retention_period = 7
}

resource "aws_docdb_cluster" "c112" {
  backup_retention_period = 6
}

resource "aws_docdb_cluster" "c113" {
  backup_retention_period = "30"
}

resource "aws_docdb_cluster" "c114" {
  backup_retention_period = var.unset
}

resource "aws_neptune_cluster" "c115" {
}

resource "aws_neptune_cluster" "c116" {
  backup_retention_period = 7
}

resource "aws_neptune_cluster" "c117" {
  backup_retention_period = 1
}

resource "aws_neptune_cluster" "c118" {
  backup_retention_period = var.unset
}
