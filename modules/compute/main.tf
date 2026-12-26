resource "aws_instance" "public" {
  ami                         = data.aws_ami.linux2023.id
  instance_type               = var.instance_type
  subnet_id                   = var.public_subnet_id
  iam_instance_profile        = var.iam_instance_profile_name
  vpc_security_group_ids      = [aws_security_group.allow_outbound_https.id]
  associate_public_ip_address = true

  metadata_options {
    http_endpoint               = "enabled"
    http_tokens                 = "required"
    http_put_response_hop_limit = 1
  }

  tags = {
    Name = "public"
  }
}

resource "aws_instance" "private" {
  ami                         = data.aws_ami.linux2023.id
  instance_type               = var.instance_type
  subnet_id                   = var.private_subnet_id
  iam_instance_profile        = var.iam_instance_profile_name
  vpc_security_group_ids      = [aws_security_group.allow_outbound_https.id]
  associate_public_ip_address = false

  metadata_options {
    http_endpoint               = "enabled"
    http_tokens                 = "required"
    http_put_response_hop_limit = 1
  }

  tags = {
    Name = "private"
  }
}
