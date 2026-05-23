output "server_ip" {
  description = "Public IP address of the EC2 instance"
  value       = aws_eip.server.public_ip
}

output "app_url" {
  description = "full app url"
  value       = "http://${aws_eip.server.public_ip}:80/"
}

output "api_url" {
  description = "api url"
  value       = "http://${aws_eip.server.public_ip}:5000/api/nft/1"
}

output "server_id" {
  description = "EC2 Instance ID"
  value       = aws_instance.server.id
}

output "ssh_command" {
  description = "Command to SSH into the server"
  value       = "ssh -i ~/.ssh/aws-key ubuntu@${aws_eip.server.public_ip}"
}

output "vpc_id" {
  description = "VPC ID"
  value       = aws_vpc.main.id
}

output "ami_used" {
  description = "AMI ID used for the instance"
  value       = data.aws_ami.ubuntu.id
}
