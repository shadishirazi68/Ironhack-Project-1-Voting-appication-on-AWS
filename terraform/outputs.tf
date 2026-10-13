output "frontend_public_ip" {
  description = "Public IP of the frontend EC2"
  value       = aws_instance.frontend.public_ip
}

output "frontend_private_ip" {
  description = "Private IP of the frontend EC2"
  value       = aws_instance.frontend.private_ip
}

output "backend_private_ip" {
  description = "Private IP of the backend EC2"
  value       = aws_instance.backend.private_ip
}

output "database_private_ip" {
  description = "Private IP of the database EC2"
  value       = aws_instance.database.private_ip
}

output "frontend_ssh_command" {
  description = "SSH command for frontend EC2"
  value       = "ssh ubuntu@${aws_instance.frontend.public_ip}"
}