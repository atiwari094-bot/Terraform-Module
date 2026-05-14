terraform {
  backend "s3" {
    bucket         = "company-terraform-state"
    key            = "dev/ec2.tfstate"
    region         = "ap-south-1"
    dynamodb_table = "terraform-lock"
  }
}
