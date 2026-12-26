output "ssm_profile_name" {
  description = "The ssm profile name for ec2 instance profile."
  value       = aws_iam_instance_profile.ssm_profile.name
}

output "iam_role_flow_logs_arn" {
  description = "The arn of iam role for flow logs."
  value       = aws_iam_role.flow_logs.arn
}
