terraform {
  backend "s3" {
    bucket         = "company-terraform-state"
    key            = "stage/ec2.tfstate"
    region         = "ap-south-1"
    dynamodb_table = "terraform-lock"
  }
}
