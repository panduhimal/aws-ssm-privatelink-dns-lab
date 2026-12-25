resource "aws_security_group" "allow_outbound_https" {
  name        = "allow_outbound_https"
  description = "Allow outbound https for ssm"
  vpc_id      = var.vpc_id

  egress {
    from_port   = 443
    to_port     = 443
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name = "allow_outbound_https"
  }
}

