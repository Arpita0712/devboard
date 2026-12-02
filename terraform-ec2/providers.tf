provider "aws" {
  region = var.aws_region
}

terraform {
  backend "s3" {
    bucket = "devboard-tf-state-arpita0712" # Replace with your exact S3 bucket name
    key    = "ec2/terraform.tfstate"
    region = var.aws_region                  
  }
}
