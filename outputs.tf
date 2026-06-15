output "website_url" {
  value       = "http://${module.ec2.public_ip}"
  description = "Open this in your browser"
}

output "instance_id" {
  value       = module.ec2.instance_id
  description = "EC2 instance ID"
}

output "vpc_id" {
  value       = module.vpc.vpc_id
  description = "VPC ID"
}
