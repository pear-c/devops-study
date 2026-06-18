output "vpc_id" {
  description = "VPC ID"
  value       = module.vpc.vpc_id
}

output "public_subnet_id" {
  description = "Public Subnet ID"
  value       = module.vpc.public_subnet_id
}

output "security_group_id" {
  description = "Security Group ID"
  value       = module.security_group.security_group_id
}

output "instance_id" {
  description = "EC2 instance ID"
  value       = module.web.instance_id
}

output "public_ip" {
  description = "EC2 public IP"
  value       = module.web.public_ip
}

output "public_dns" {
  description = "EC2 public DNS"
  value       = module.web.public_dns
}
