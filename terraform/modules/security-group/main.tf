resource "aws_security_group" "this" {
  name        = var.sg_name
  description = var.description
  vpc_id      = var.vpc_id

  tags = {
    Name        = var.sg_name
    Environment = var.environment
  }
}
