resource "aws_security_group" "this" {
  name        = var.sg_name
  description = var.description

  tags = {
    Name        = var.sg_name
    Environment = var.environment
  }
}
