output "manager_instance_ids" {
  description = "Instance IDs of the 3 manager nodes"
  value       = aws_instance.manager[*].id
}

output "worker_instance_ids" {
  description = "Instance IDs of the 2 worker nodes"
  value       = aws_instance.worker[*].id
}

output "manager_instance_ips" {
  description = "Private IPs of the 3 manager nodes"
  value       = aws_instance.manager[*].private_ip
}

output "worker_instance_ips" {
  description = "Private IPs of the 2 worker nodes"
  value       = aws_instance.worker[*].private_ip
}

output "vpc_id" {
  description = "VPC ID"
  value       = module.vpc.vpc_id
}

output "public_subnet_id" {
  description = "Public subnet ID"
  value       = module.vpc.public_subnets[0]
}

output "private_subnet_id" {
  description = "Private subnet ID"
  value       = module.vpc.private_subnets[0]
}

output "bastion_public_ip" {
  description = "Public IP of the bastion host"
  value       = aws_instance.bastion.public_ip
}

output "bastion_ssh_command" {
  description = "SSH command to reach manager-1 via the bastion"
  value       = "ssh -J ubuntu@${aws_instance.bastion.public_ip} ubuntu@${aws_instance.manager[0].private_ip}"
}