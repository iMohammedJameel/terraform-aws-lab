project-name  = "my-lab"
environment   = "prod"
aws_region    = "us-east-1"
vpc_cidr      = "172.40.0.0/16"
subnet_cidr   = "172.40.1.0/24"
instance_type = "t3.small"

tags = {
  Project     = "my-lab"
  Environment = "prod"
  ManagedBy   = "Terraform"
}
