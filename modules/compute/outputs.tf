output "public_instance_id" {
  description = "The ID of the public ec2."
  value       = aws_instance.public.id
}

output "public_instance_ip" {
  description = "The IP address of the public ec2."
  value       = aws_instance.public.public_ip
}

output "private_instance_id" {
  description = "The ID of the private ec2."
  value       = aws_instance.private.id
}
