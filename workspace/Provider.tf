terraform{
    required_providers {
        aws = {
            source = "hashicorp/aws"
            version = "~> 4.0"
        }
    }

    backend "s3" {
    bucket = "roboshop-terraform-state-bucket-1"
    key    = "workspace.tfstate"
    region = "ap-south-1"
    encrypt = true
    use_lockfile = true
    }

}

provider "aws" {
    region = var.region
}