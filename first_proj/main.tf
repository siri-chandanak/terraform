provider "aws" {
    region = "us-east-1"
    access_key = "AKIAXYKJS474JJIM7TQD"
    secret_key = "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"
}

resource "aws_vpc" "my_vpc" {
    cidr_block = "192.168.0.0/24"
    tags = {
        Name = "Terraform_VPC"
    }
}