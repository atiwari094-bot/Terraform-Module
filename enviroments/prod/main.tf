module "ec2" {
  source = "../../modules/ec2"

  ami_id          = var.ami_id
  instance_type   = var.instance_type
  subnet_id       = var.subnet_id
  security_groups = var.security_groups
  key_name        = var.key_name

  instance_name = "prod-server"

  common_tags = {
    Environment = "prod"
    Project     = "payment-app"
    Owner       = "platform-team"
  }
}
