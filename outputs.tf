output "instance_id" {
  description = "EC2 instance ID"
  value	      = module.web.instance_id
}

output "public_ip" {
  description = "EC2 public IP"
  value       = module.web.public_ip
}

output "public_dns" {
  description = "EC2 public DNS"
  value       = module.web.public_dns
}
