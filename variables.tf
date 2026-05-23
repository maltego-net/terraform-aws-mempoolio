variable "aws_region" {
  description = "AWS region to deploy resources"
  type        = string
  default     = "eu-central-1" # Frankfurt — closest to Hamburg
}

variable "environment" {
  description = "Environment name (dev, staging, production)"
  type        = string
  default     = "dev"
}

variable "instance_type" {
  description = "EC2 instance type"
  type        = string
  default     = "t3.micro" # Free Tier eligible
}

variable "instance_name" {
  description = "Name tag for the EC2 instance"
  type        = string
  default     = "devops-server"
}

variable "ssh_public_key_path" {
  description = "Path to your SSH public key"
  type        = string
  default     = "~/.ssh/aws-key.pub"
}

variable "allowed_ssh_cidr" {
  description = "CIDR block allowed to SSH (set to your IP for security)"
  type        = string
  default     = "0.0.0.0/0" # WARNING: open to all — restrict in production!
}
