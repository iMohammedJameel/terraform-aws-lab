variable "project_name" {
  type = string
}

variable "environment" {
  type = string
}

variable "instance_type" {
  type    = string
  default = "t2.micro"
}

variable "subnet_id" {
  type        = string
  description = "Subnet to launch the instance in"
}

variable "vpc_id" {
  type        = string
  description = "VPC ID for the security group"
}

variable "tags" {
  type    = map(string)
  default = {}
}
