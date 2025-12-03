module "vpc" {
  source                       = "../module/vpc"
  projet_name                  = var.projet_name
  vpc_cidr                     = var.vpc_cidr
  public_subnet_cidr_az1       = var.public_subnet_cidr_az1
  public_subnet_cidr_az2       = var.public_subnet_cidr_az2
  private_app_subnet_cidr_az1  = var.private_app_subnet_cidr_az1
  private_app_subnet_cidr_az2  = var.private_app_subnet_cidr_az2
  private_data_subnet_cidr_az1 = var.private_data_subnet_cidr_az1
  private_data_subnet_cidr_az2 = var.private_data_subnet_cidr_az2

}
module "NAT" {
  source                    = "../module/NAT"
  vpc_id                    = module.vpc.vpc_id
  public_subnet_az1_id      = module.vpc.public_subnet_az1_id
  internet_gateway          = module.vpc.internet_gateway
  public_subnet_az2_id      = module.vpc.public_subnet_az2_id
  private_app_subnet_az1_id = module.vpc.private_app_subnet_az1_id
  private_app_subnet_az2_id = module.vpc.private_app_subnet_az2_id

}
module "KEY" {
  source = "../module/KEY"
  project_name = module.vpc.projet_name
  key_name = var.key_name
}
module "sg_template" {
  source = "../module/SG-TEMPLATE"
  vpc_id = module.vpc.vpc_id
  my_ip = var.my_ip
}
module "template" {
  source = "../module/TEMPLATE"
  ami = var.ami
  instance_type = var.instance_type
  template_sg = module.sg_template.template_sg
  key_name = module.KEY.key_name
  projet_name = module.vpc.projet_name
  template_app_sg = module.sg_template.template_app_sg
}
module "LB" {
  source = "../module/LB"
  public_subnet_az1_id = module.vpc.public_subnet_az1_id
  public_subnet_az2_id = module.vpc.public_subnet_az2_id
  vpc_id = module.vpc.vpc_id
  projet_name = module.vpc.projet_name
  template = module.template.template

}
module "LB_INT" {
  source = "../module/LB_INT"
  private_app_subnet_az1_id = module.vpc.private_app_subnet_az1_id
  private_app_subnet_az2_id = module.vpc.private_app_subnet_az2_id
  vpc_id = module.vpc.vpc_id
  projet_name = module.vpc.projet_name
  template_app = module.template.template_app
}
module "BASTION" {
  source = "../module/BASTION"
  ami = module.template.ami
  instance_type = module.template.instance_type
  bastion_sg = module.sg_template.bastion_sg
  key_name = module.KEY.key_name
  projet_name = module.vpc.projet_name
  public_subnet_az1_id = module.vpc.public_subnet_az1_id
}
module "RDS" {
  source = "../module/RDS"
  private_data_subnet_az1_id = module.vpc.private_data_subnet_az1_id
  private_data_subnet_az2_id = module.vpc.private_data_subnet_az2_id
  projet_name = module.vpc.projet_name
  instance_class = var.instance_class
  engine_version = var.engine_version
  engine = var.engine
  allocated_storage = var.allocated_storage
  rds_sg = module.sg_template.rds_sg
}