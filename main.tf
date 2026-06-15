# ─── VPC Module ─────────────────────────────────────────────────────────────
module "vpc" {
  source = "./modules/vpc"

  project_name = var.project-name
  environment  = var.environment
  vpc_cidr     = var.vpc_cidr
  subnet_cidr  = var.subnet_cidr
  tags         = {}
}

# ─── EC2 Module ─────────────────────────────────────────────────────────────
module "ec2" {
  source = "./modules/ec2"
  #module  -> variable --> root
  project_name  = var.project-name
  environment   = var.environment
  instance_type = var.instance_type
  subnet_id     = module.vpc.subnet_id # output from VPC module
  vpc_id        = module.vpc.vpc_id    # output from VPC module
  tags          = var.tags
}
