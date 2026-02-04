module "keypair" {
  source   = "./modules/keypair"
  key_name = "strapi-key"
}

module "ec2" {
  source         = "./modules/ec2"
  ami            = "ami-0532be01f26a3de55"
  instance_type  = "t3.micro"
  key_name       = module.keypair.key_name
}
