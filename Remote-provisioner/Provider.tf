terraform {
    required_providers {
        aws ={
            source = "hashicorp/aws"
            version = "~> 5.0"
        }
    }
    backend "s3" {
        bucket = "roboshop-terraform-state-bucket-1"
        key    = "remote-provisioner.tfstate"
        region = "ap-south-1"
        encrypt = true
        use_lockfile = true
    }
}

provider "aws" {
    region = "ap-south-1"
}