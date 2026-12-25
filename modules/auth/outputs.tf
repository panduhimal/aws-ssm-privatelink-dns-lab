output "ssm_profile_name" {
  description = "The ssm profile name for ec2 instance profile."
  value       = aws_iam_instance_profile.ssm_profile.name
}
