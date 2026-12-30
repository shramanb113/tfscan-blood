variable "unset" {}
variable "yes" {
  default = true
}

resource "aws_lb_listener" "c1" {
}

resource "aws_lb_listener" "c2" {
  protocol = "HTTPS"
}

resource "aws_lb_listener" "c3" {
  protocol = "HTTP"
}

resource "aws_lb_listener" "c4" {
  protocol = "HTTP"
  default_action {
  type = "redirect"
  redirect {
  protocol = "HTTPS"
  status_code = "HTTP_301"
  }
  }
}

resource "aws_lb_listener" "c5" {
  protocol = "HTTP"
  default_action {
  type = "redirect"
  redirect {
  status_code = "HTTP_301"
  }
  }
}

resource "aws_lb_listener" "c6" {
  protocol = "HTTP"
  default_action {
  type = "forward"
  }
}

resource "aws_lb_listener" "c7" {
  protocol = var.unset
}

resource "aws_lb_listener" "c8" {
  protocol = "GENEVE"
}

resource "aws_elasticsearch_domain" "c9" {
}

resource "aws_elasticsearch_domain" "c10" {
  cluster_config {
  instance_count = 1
  }
}

resource "aws_elasticsearch_domain" "c11" {
  cluster_config {
  instance_count = 3
  }
}

resource "aws_elasticsearch_domain" "c12" {
  cluster_config {
  instance_count = 3
  }
  node_to_node_encryption {
  enabled = true
  }
}

resource "aws_elasticsearch_domain" "c13" {
  cluster_config {
  instance_count = 3
  dedicated_master_count = 3
  zone_awareness_enabled = true
  }
  node_to_node_encryption {
  enabled = false
  }
}

resource "aws_elasticsearch_domain" "c14" {
  cluster_config {
  instance_count = var.unset
  dedicated_master_count = 2
  }
}

resource "aws_elasticsearch_domain" "c15" {
  log_publishing_options {
  log_type = "AUDIT_LOGS"
  cloudwatch_log_group_arn = "a"
  enabled = true
  }
}

resource "aws_elasticsearch_domain" "c16" {
  log_publishing_options {
  log_type = "AUDIT_LOGS"
  cloudwatch_log_group_arn = "a"
  enabled = false
  }
}

resource "aws_elasticsearch_domain" "c17" {
  log_publishing_options {
  log_type = "INDEX_SLOW_LOGS"
  cloudwatch_log_group_arn = "a"
  }
}

resource "aws_cloudfront_distribution" "c18" {
}

resource "aws_cloudfront_distribution" "c19" {
  default_cache_behavior {
  viewer_protocol_policy = "allow-all"
  }
}

resource "aws_cloudfront_distribution" "c20" {
  default_cache_behavior {
  viewer_protocol_policy = "https-only"
  }
  ordered_cache_behavior {
  viewer_protocol_policy = "allow-all"
  }
}

resource "aws_cloudfront_distribution" "c21" {
  origin_group {
  failover_criteria {
  status_codes = [500]
  }
  member {
  origin_id = "a"
  }
  member {
  origin_id = "b"
  }
  }
}

resource "aws_cloudfront_distribution" "c22" {
  origin_group {
  failover_criteria {
  status_codes = [500]
  }
  member {
  origin_id = "a"
  }
  }
}

resource "aws_cloudfront_distribution" "c23" {
  origin_group {
  origin_id = "x"
  }
}

resource "aws_eks_cluster" "c24" {
}

resource "aws_eks_cluster" "c25" {
  vpc_config {
  endpoint_public_access = false
  }
}

resource "aws_eks_cluster" "c26" {
  vpc_config {
  public_access_cidrs = ["10.0.0.0/8"]
  }
}

resource "aws_eks_cluster" "c27" {
  vpc_config {
  public_access_cidrs = ["0.0.0.0/0"]
  }
}

resource "aws_eks_cluster" "c28" {
  vpc_config {
  subnet_ids = []
  }
}

resource "aws_eks_cluster" "c29" {
  vpc_config {
  public_access_cidrs = var.unset
  }
}

resource "aws_eks_cluster" "c30" {
  vpc_config {
  public_access_cidrs = []
  }
}

resource "aws_api_gateway_method" "c31" {
  http_method = "GET"
  authorization = "NONE"
}

resource "aws_api_gateway_method" "c32" {
  http_method = "GET"
  authorization = "AWS_IAM"
}

resource "aws_api_gateway_method" "c33" {
  http_method = "OPTIONS"
  authorization = "NONE"
}

resource "aws_api_gateway_method" "c34" {
  http_method = "GET"
  authorization = "NONE"
  api_key_required = true
}

resource "aws_api_gateway_method" "c35" {
  http_method = "GET"
  authorization = "NONE"
  api_key_required = false
}

resource "aws_api_gateway_method" "c36" {
  http_method = var.unset
}

resource "aws_ecs_cluster" "c37" {
}

resource "aws_ecs_cluster" "c38" {
  setting {
  name = "containerInsights"
  value = "enabled"
  }
}

resource "aws_ecs_cluster" "c39" {
  setting {
  name = "containerInsights"
  value = "disabled"
  }
}

resource "aws_ecs_cluster" "c40" {
  setting {
  name = "containerInsights"
  value = "enhanced"
  }
}

resource "aws_ecs_cluster" "c41" {
  configuration {
  execute_command_configuration {
  logging = "NONE"
  }
  }
}

resource "aws_ecs_cluster" "c42" {
  configuration {
  execute_command_configuration {
  logging = "OVERRIDE"
  }
  }
}

resource "aws_ecs_cluster" "c43" {
  configuration {
  execute_command_configuration {
  kms_key_id = "k"
  log_configuration {
  s3_bucket_encryption_enabled = true
  }
  }
  }
}

resource "aws_ecs_cluster" "c44" {
  configuration {
  execute_command_configuration {
  kms_key_id = "k"
  log_configuration {
  s3_bucket_encryption_enabled = false
  }
  }
  }
}

resource "aws_codebuild_project" "c45" {
}

resource "aws_codebuild_project" "c46" {
  artifacts {
  type = "NO_ARTIFACTS"
  }
}

resource "aws_codebuild_project" "c47" {
  artifacts {
  type = "S3"
  encryption_disabled = true
  }
}

resource "aws_codebuild_project" "c48" {
  artifacts {
  type = "S3"
  }
  encryption_key = "k"
  logs_config {
  s3_logs {
  status = "ENABLED"
  }
  }
}

resource "aws_codebuild_project" "c49" {
  artifacts {
  type = "CODEPIPELINE"
  }
  logs_config {
  }
}

resource "aws_msk_cluster" "c50" {
}

resource "aws_msk_cluster" "c51" {
  logging_info {
  broker_logs {
  s3 {
  enabled = true
  }
  }
  }
}

resource "aws_msk_cluster" "c52" {
  logging_info {
  broker_logs {
  s3 {
  enabled = false
  }
  }
  }
  encryption_info {
  encryption_in_transit {
  client_broker = "TLS"
  }
  }
}

resource "aws_msk_cluster" "c53" {
  encryption_info {
  encryption_in_transit {
  client_broker = "TLS_PLAINTEXT"
  }
  }
}

resource "aws_msk_cluster" "c54" {
  encryption_info {
  encryption_in_transit {
  in_cluster = false
  }
  }
}

resource "aws_msk_cluster" "c55" {
  encryption_info {
  }
}

resource "aws_docdb_cluster" "c56" {
}

resource "aws_docdb_cluster" "c57" {
  enabled_cloudwatch_logs_exports = ["audit"]
}

resource "aws_docdb_cluster" "c58" {
  enabled_cloudwatch_logs_exports = ["slowquery"]
}

resource "aws_docdb_cluster" "c59" {
  enabled_cloudwatch_logs_exports = var.unset
}

resource "aws_docdb_cluster_parameter_group" "c60" {
}

resource "aws_docdb_cluster_parameter_group" "c61" {
  parameter {
  name = "tls"
  value = "disabled"
  }
}

resource "aws_docdb_cluster_parameter_group" "c62" {
  parameter {
  name = "tls"
  value = "enabled"
  }
  parameter {
  name = "audit_logs"
  value = "all"
  }
}

resource "aws_docdb_cluster_parameter_group" "c63" {
  parameter {
  name = "audit_logs"
  value = "disabled"
  }
}

resource "aws_docdb_cluster_parameter_group" "c64" {
  parameter {
  name = "audit_logs"
  value = "ddl"
  }
}

resource "aws_elb" "c65" {
}

resource "aws_elb" "c66" {
  access_logs {
  bucket = "b"
  }
}

resource "aws_elb" "c67" {
  access_logs {
  bucket = "b"
  enabled = false
  }
}

resource "aws_elb" "c68" {
  listener {
  instance_protocol = "HTTP"
  lb_protocol = "http"
  }
}

resource "aws_elb" "c69" {
  listener {
  instance_protocol = "https"
  ssl_certificate_id = "c"
  }
}

resource "aws_elb" "c70" {
  listener {
  instance_protocol = "SSL"
  }
}

resource "aws_elb" "c71" {
  listener {
  instance_protocol = var.unset
  ssl_certificate_id = "c"
  }
}

resource "aws_glue_data_catalog_encryption_settings" "c72" {
}

resource "aws_glue_data_catalog_encryption_settings" "c73" {
  data_catalog_encryption_settings {
  encryption_at_rest {
  catalog_encryption_mode = "SSE-KMS"
  sse_aws_kms_key_id = "k"
  }
  connection_password_encryption {
  return_connection_password_encrypted = true
  aws_kms_key_id = "k"
  }
  }
}

resource "aws_glue_data_catalog_encryption_settings" "c74" {
  data_catalog_encryption_settings {
  encryption_at_rest {
  catalog_encryption_mode = "DISABLED"
  }
  }
}

resource "aws_ecs_task_definition" "c75" {
}

resource "aws_ecs_task_definition" "c76" {
  volume {
  name = "v"
  efs_volume_configuration {
  file_system_id = "f"
  transit_encryption = "ENABLED"
  }
  }
}

resource "aws_ecs_task_definition" "c77" {
  volume {
  name = "v"
  efs_volume_configuration {
  file_system_id = "f"
  }
  }
}

resource "aws_ecs_task_definition" "c78" {
  execution_role_arn = "a"
  task_role_arn = "a"
}

resource "aws_ecs_task_definition" "c79" {
  execution_role_arn = "a"
  task_role_arn = "b"
}

resource "aws_ecs_task_definition" "c80" {
  execution_role_arn = null
  task_role_arn = null
}

resource "aws_glue_security_configuration" "c81" {
}

resource "aws_glue_security_configuration" "c82" {
  encryption_configuration {
  cloudwatch_encryption {
  cloudwatch_encryption_mode = "SSE-KMS"
  kms_key_arn = "k"
  }
  job_bookmarks_encryption {
  job_bookmarks_encryption_mode = "CSE-KMS"
  kms_key_arn = "k"
  }
  s3_encryption {
  s3_encryption_mode = "SSE-S3"
  }
  }
}

resource "aws_glue_security_configuration" "c83" {
  encryption_configuration {
  s3_encryption {
  s3_encryption_mode = "DISABLED"
  }
  }
}

resource "aws_eks_node_group" "c84" {
}

resource "aws_eks_node_group" "c85" {
  remote_access {
  ec2_ssh_key = "k"
  }
}

resource "aws_eks_node_group" "c86" {
  remote_access {
  ec2_ssh_key = "k"
  source_security_group_ids = ["a"]
  }
}

resource "aws_neptune_cluster" "c87" {
}

resource "aws_neptune_cluster" "c88" {
  enable_cloudwatch_logs_exports = ["audit"]
}

resource "aws_neptune_cluster" "c89" {
  enable_cloudwatch_logs_exports = []
}

resource "aws_redshift_parameter_group" "c90" {
}

resource "aws_redshift_parameter_group" "c91" {
  parameter {
  name = "require_ssl"
  value = true
  }
}

resource "aws_redshift_parameter_group" "c92" {
  parameter {
  name = "require_ssl"
  value = "true"
  }
}

resource "aws_redshift_parameter_group" "c93" {
  parameter {
  name = "require_ssl"
  value = "false"
  }
}

resource "aws_emr_cluster" "c94" {
}

resource "aws_emr_cluster" "c95" {
  kerberos_attributes {
  realm = "r"
  }
}

resource "aws_emr_cluster" "c96" {
  kerberos_attributes {
  }
}

resource "aws_config_configuration_aggregator" "c97" {
}

resource "aws_config_configuration_aggregator" "c98" {
  account_aggregation_source {
  account_ids = []
  all_regions = false
  }
}

resource "aws_config_configuration_aggregator" "c99" {
  organization_aggregation_source {
  role_arn = "a"
  }
}

resource "aws_rds_global_cluster" "c100" {
}

resource "aws_rds_global_cluster" "c101" {
  storage_encrypted = true
}

resource "aws_rds_global_cluster" "c102" {
  storage_encrypted = false
}

resource "aws_rds_global_cluster" "c103" {
  source_db_cluster_identifier = "x"
}

resource "aws_rds_global_cluster" "c104" {
  storage_encrypted = var.unset
}

resource "aws_s3_bucket" "c105" {
}

resource "aws_s3_bucket" "c106" {
  object_lock_configuration {
  object_lock_enabled = "Enabled"
  }
}

resource "aws_s3_bucket" "c107" {
  object_lock_configuration {
  rule {
  }
  }
}

resource "aws_s3_bucket" "c108" {
  object_lock_configuration = {
  object_lock_enabled = "Enabled"
  }
}

resource "aws_secretsmanager_secret" "c109" {
}

resource "aws_secretsmanager_secret" "c110" {
  kms_key_id = "alias/aws/secretsmanager"
}

resource "aws_secretsmanager_secret" "c111" {
  kms_key_id = "mine"
}

resource "aws_secretsmanager_secret" "c112" {
  kms_key_id = ""
}

resource "aws_secretsmanager_secret" "c113" {
  kms_key_id = var.unset
}

resource "aws_imagebuilder_image_recipe" "c114" {
}

resource "aws_imagebuilder_image_recipe" "c115" {
  block_device_mapping {
  ebs {
  encrypted = true
  kms_key_id = "k"
  }
  }
}

resource "aws_imagebuilder_image_recipe" "c116" {
  block_device_mapping {
  ebs {
  encrypted = false
  kms_key_id = "k"
  }
  }
}

resource "aws_imagebuilder_image_recipe" "c117" {
  block_device_mapping {
  ebs {
  encrypted = true
  }
  }
}

resource "aws_ami" "c118" {
}

resource "aws_ami" "c119" {
  ebs_block_device {
  device_name = "a"
  snapshot_id = "s"
  }
}

resource "aws_ami" "c120" {
  ebs_block_device {
  device_name = "a"
  }
}

resource "aws_ami" "c121" {
  ebs_block_device {
  device_name = "a"
  encrypted = false
  }
}

resource "aws_ami" "c122" {
  ebs_block_device {
  device_name = "a"
  encrypted = true
  }
}

resource "aws_mq_broker" "c123" {
  engine_type = "ActiveMQ"
  engine_version = "5.17.6"
}

resource "aws_mq_broker" "c124" {
  engine_type = "ActiveMQ"
  engine_version = "5.15.0"
}

resource "aws_mq_broker" "c125" {
  engine_type = "RabbitMQ"
  engine_version = "3.11.20"
}

resource "aws_mq_broker" "c126" {
  engine_type = "RabbitMQ"
  engine_version = "3.13"
}

resource "aws_mq_broker" "c127" {
  engine_type = "RabbitMQ"
  engine_version = var.unset
}

resource "aws_mq_broker" "c128" {
  engine_version = "5.17.6"
}

resource "aws_load_balancer_policy" "c129" {
}

resource "aws_load_balancer_policy" "c130" {
  policy_attribute {
  name = "Protocol-TLSv1"
  value = "true"
  }
}

resource "aws_load_balancer_policy" "c131" {
  policy_attribute {
  name = "Protocol-TLSv1"
  value = false
  }
}

resource "aws_load_balancer_policy" "c132" {
  policy_attribute {
  name = "Reference-Security-Policy"
  value = "ELBSecurityPolicy-2016-08"
  }
}

resource "aws_load_balancer_policy" "c133" {
  policy_attribute {
  name = "Reference-Security-Policy"
  value = "ELBSecurityPolicy-TLS-1-2-2017-01"
  }
}

resource "aws_kinesis_firehose_delivery_stream" "c134" {
}

resource "aws_kinesis_firehose_delivery_stream" "c135" {
  kinesis_source_configuration {
  role_arn = "a"
  }
}

resource "aws_kinesis_firehose_delivery_stream" "c136" {
  server_side_encryption {
  enabled = true
  }
}

resource "aws_kinesis_firehose_delivery_stream" "c137" {
  server_side_encryption {
  enabled = true
  key_type = "CUSTOMER_MANAGED_CMK"
  key_arn = "k"
  }
}

resource "aws_kinesis_firehose_delivery_stream" "c138" {
  server_side_encryption {
  enabled = false
  }
}

resource "aws_db_instance" "c139" {
  engine = "postgres"
  engine_version = "14.1"
}

resource "aws_db_instance" "c140" {
  engine = "postgres"
  engine_version = "13.2"
}

resource "aws_db_instance" "c141" {
  engine = "postgres"
  engine_version = "13"
}

resource "aws_db_instance" "c142" {
  engine = "postgres"
  engine_version = "9.6.23"
}

resource "aws_db_instance" "c143" {
  engine = "postgres"
  engine_version = var.unset
}

resource "aws_db_instance" "c144" {
  engine = "aurora-postgresql"
  engine_version = "11.8"
}

resource "aws_db_instance" "c145" {
  engine = "aurora-postgresql"
  engine_version = "12.4"
}

resource "aws_db_instance" "c146" {
  engine = "mysql"
  engine_version = "8.0"
}

resource "aws_dlm_lifecycle_policy" "c147" {
}

resource "aws_dlm_lifecycle_policy" "c148" {
  policy_details {
  action {
  name = "a"
  cross_region_copy {
  target = "t"
  encryption_configuration {
  encryption = true
  cmk_arn = "k"
  }
  }
  }
  }
}

resource "aws_dlm_lifecycle_policy" "c149" {
  policy_details {
  action {
  name = "a"
  cross_region_copy {
  target = "t"
  encryption_configuration {
  encryption = false
  }
  }
  }
  }
}

resource "aws_dlm_lifecycle_policy" "c150" {
  policy_details {
  schedule {
  name = "s"
  cross_region_copy_rule {
  target = "t"
  encrypted = true
  }
  }
  }
}

resource "aws_dlm_lifecycle_policy" "c151" {
  policy_details {
  schedule {
  name = "s"
  cross_region_copy_rule {
  target = "t"
  encrypted = false
  }
  }
  }
}

resource "aws_dlm_lifecycle_policy" "c152" {
  policy_details {
  schedule {
  name = "s"
  }
  }
}

resource "aws_codecommit_approval_rule_template" "c153" {
}

resource "aws_codecommit_approval_rule_template" "c154" {
  content = jsonencode({ Statements = [{ NumberOfApprovalsNeeded = 2 }] })
}

resource "aws_codecommit_approval_rule_template" "c155" {
  content = jsonencode({ Statements = [{ NumberOfApprovalsNeeded = 1 }] })
}

resource "aws_codecommit_approval_rule_template" "c156" {
  content = var.unset
}

resource "aws_cloudfront_response_headers_policy" "c157" {
}

resource "aws_cloudfront_response_headers_policy" "c158" {
  security_headers_config {
  strict_transport_security {
  access_control_max_age_sec = 31536000
  include_subdomains = true
  preload = true
  override = true
  }
  }
}

resource "aws_cloudfront_response_headers_policy" "c159" {
  security_headers_config {
  strict_transport_security {
  access_control_max_age_sec = 100
  include_subdomains = true
  preload = true
  override = true
  }
  }
}

resource "aws_cloudfront_response_headers_policy" "c160" {
  security_headers_config {
  strict_transport_security {
  access_control_max_age_sec = 31536000
  override = true
  }
  }
}

resource "aws_lb_target_group" "c161" {
  protocol = "HTTP"
  health_check {
  path = "/h"
  }
}

resource "aws_lb_target_group" "c162" {
  protocol = "HTTPS"
}

resource "aws_lb_target_group" "c163" {
  protocol = "TCP"
}

resource "aws_lb_target_group" "c164" {
}

resource "aws_keyspaces_table" "c165" {
}

resource "aws_keyspaces_table" "c166" {
  encryption_specification {
  type = "CUSTOMER_MANAGED_KMS_KEY"
  kms_key_identifier = "k"
  }
}

resource "aws_keyspaces_table" "c167" {
  encryption_specification {
  type = "AWS_OWNED_KMS_KEY"
  }
}

resource "aws_dms_endpoint" "c168" {
  engine_name = "s3"
}

resource "aws_dms_endpoint" "c169" {
  engine_name = "s3"
  s3_settings {
  server_side_encryption_kms_key_id = "k"
  }
}

resource "aws_dms_endpoint" "c170" {
  engine_name = "mysql"
}

resource "aws_dms_endpoint" "c171" {
  engine_name = "mysql"
  kms_key_arn = "k"
}

resource "aws_elastic_beanstalk_environment" "c172" {
}

resource "aws_elastic_beanstalk_environment" "c173" {
  setting {
  namespace = "aws:elasticbeanstalk:healthreporting:system"
  name = "HealthStreamingEnabled"
  value = "True"
  }
}

resource "aws_elastic_beanstalk_environment" "c174" {
  setting {
  namespace = "aws:elasticbeanstalk:healthreporting:system"
  name = "HealthStreamingEnabled"
  value = "False"
  }
}

resource "aws_elastic_beanstalk_environment" "c175" {
  setting {
  namespace = "aws:elasticbeanstalk:managedactions"
  name = "ManagedActionsEnabled"
  value = true
  }
}

resource "aws_autoscaling_group" "c176" {
}

resource "aws_autoscaling_group" "c177" {
  launch_template {
  id = "a"
  }
}

resource "aws_autoscaling_group" "c178" {
  mixed_instances_policy {
  launch_template {
  }
  }
}

resource "aws_autoscaling_group" "c179" {
  mixed_instances_policy {
  instances_distribution {
  }
  }
}

resource "aws_ecs_service" "c180" {
}

resource "aws_ecs_service" "c181" {
  launch_type = "FARGATE"
}

resource "aws_ecs_service" "c182" {
  launch_type = "FARGATE"
  platform_version = "1.3.0"
}

resource "aws_ecs_service" "c183" {
  launch_type = "FARGATE"
  platform_version = "LATEST"
}

resource "aws_transfer_server" "c184" {
}

resource "aws_transfer_server" "c185" {
  protocols = ["SFTP", "FTP"]
}

resource "aws_transfer_server" "c186" {
  protocols = ["SFTP"]
}

resource "aws_lambda_permission" "c187" {
  principal = "s3.amazonaws.com"
}

resource "aws_lambda_permission" "c188" {
  principal = "s3.amazonaws.com"
  source_arn = "a"
}

resource "aws_lambda_permission" "c189" {
  principal = "123456789012"
}

resource "aws_lambda_permission" "c190" {
  principal = var.unset
}

resource "aws_codegurureviewer_repository_association" "c191" {
}

resource "aws_codegurureviewer_repository_association" "c192" {
  kms_key_details {
  encryption_option = "CUSTOMER_MANAGED_CMK"
  }
}

resource "aws_codegurureviewer_repository_association" "c193" {
  kms_key_details {
  encryption_option = "AWS_OWNED_CMK"
  }
}

resource "aws_redshift_cluster" "c194" {
}

resource "aws_redshift_cluster" "c195" {
  master_username = "admin"
}

resource "aws_redshift_cluster" "c196" {
  master_username = "admin"
  publicly_accessible = false
}

resource "aws_redshift_cluster" "c197" {
  master_username = "admin"
  publicly_accessible = "true"
}

resource "aws_redshift_cluster" "c198" {
  master_username = "boss"
}

resource "aws_s3_access_point" "c199" {
}

resource "aws_s3_access_point" "c200" {
  public_access_block_configuration {
  ignore_public_acls = false
  block_public_acls = false
  block_public_policy = false
  restrict_public_buckets = false
  }
}

resource "aws_s3_access_point" "c201" {
  public_access_block_configuration {
  block_public_acls = true
  }
}
