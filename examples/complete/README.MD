This is complete config to work with this module

## USAGE

''''
provider "aws" {
  region = "eu-north-1"
}

module "vpc" {
  source = "./module/vpc"
  
  vpc_config = {
   cidr_block = "10.0.0.0/16"
    name = "my-vpc"
}

subnet_config = {
    public_subnet-1 = {
      cidr_block = "10.0.1.0/24"
      availability_zone = "eu-north-1a"
      public = true
    }

      public_subnet-2 = {
      cidr_block = "10.0.2.0/24"
      availability_zone = "eu-north-1b"
      public = true
    }
    private_subnet = {
      cidr_block = "10.0.3.0/24"
      availability_zone = "eu-north-1c"
    }
}
}
'''