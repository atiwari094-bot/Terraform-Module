resource "aws_instance" "server" {
  ami                    = var.ami_id
  instance_type          = var.instance_type
  subnet_id              = var.subnet_id
  vpc_security_group_ids = var.security_groups
  key_name               = var.key_name

  monitoring = true

  root_block_device {
    volume_size = 20
    encrypted   = true
  }

  tags = merge(
    var.common_tags,
    {
      Name = var.instance_name
    }
  )
}
