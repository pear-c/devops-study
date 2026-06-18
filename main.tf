terraform {
  backend "s3" {
    bucket  	 = "terraform-study-state-879381244126"
    key		 = "study/terraform.tfstate"
    region       = "ap-northeast-2"
    use_lockfile = true
    encrypt	 = true
  }
}

provider "aws" {
  region = "ap-northeast-2"
}

module "web" {
  source        = "./modules/ec2"
  ami           = "ami-05d2438ca66594916"
  instance_type = var.instance_type
  name          = "terraform-study-v2"
}
