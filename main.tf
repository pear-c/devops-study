terraform {
  backend "s3" {
    bucket       = "terraform-study-state-879381244126"
    key          = "study/terraform.tfstate"
    region       = "ap-northeast-2"
    use_lockfile = true
    encrypt      = true
  }
}

provider "aws" {
  region = "ap-northeast-2"
}

resource "aws_key_pair" "this" {
  key_name   = "terraform-study-key"
  public_key = file(pathexpand("~/.ssh/terraform-study.pub"))
}

module "vpc" {
  source            = "./modules/vpc"
  name              = "terraform-study"
  vpc_cidr          = "10.0.0.0/16"
  subnet_cidr       = "10.0.1.0/24"
  availability_zone = "ap-northeast-2a"
}

module "security_group" {
  source = "./modules/security_group"
  name   = "terraform-study"
  vpc_id = module.vpc.vpc_id
}

module "web" {
  source             = "./modules/ec2"
  ami                = "ami-05d2438ca66594916"
  instance_type      = var.instance_type
  name               = "terraform-study-web"
  subnet_id          = module.vpc.public_subnet_id
  security_group_ids = [module.security_group.security_group_id]
  key_name           = aws_key_pair.this.key_name
}
