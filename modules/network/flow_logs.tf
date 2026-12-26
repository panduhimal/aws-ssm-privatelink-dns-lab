resource "aws_cloudwatch_log_group" "flow_logs" {
  name              = "/lab/${var.project_prefix}/vpc-flowlogs"
  retention_in_days = 1
}

resource "aws_flow_log" "vpc_flow_logs" {
  vpc_id                   = aws_vpc.main.id
  traffic_type             = "ALL"
  log_destination          = aws_cloudwatch_log_group.flow_logs.arn
  iam_role_arn             = var.iam_role_flow_logs_arn
  max_aggregation_interval = 60
}
