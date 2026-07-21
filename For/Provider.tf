terraform {
    required_providers {
        aws = {
            source  = "hashicorp/aws"
            version = "~> 6.0"
        }
    }

    backend "s3" {
    bucket = "remote-tr-state-file-vpc-1"
    key    = "test-stage-for.tfstate"
    region = "ap-south-1"
    use_lockfile= true
    encrypt = true
  }
}

provider "aws" {
    region= "ap-south-1"
}
