# terraform-aws-infrastructure

[![Terraform](https://img.shields.io/badge/Terraform-1.7+-7B42BC?logo=terraform&logoColor=white)](https://www.terraform.io/)
[![AWS](https://img.shields.io/badge/AWS-Free_Tier-FF9900?logo=amazonaws&logoColor=white)](https://aws.amazon.com/free/)
[![License: MIT](https://img.shields.io/badge/License-MIT-yellow)](LICENSE)

> Infrastructure as Code — provisioning a production-ready AWS environment with a single `terraform apply` command.

---

## What this project does

Deploys a complete cloud environment on AWS using Terraform:

- **EC2 instance** (Ubuntu 22.04) with Docker pre-installed
- **VPC** with public subnet and internet gateway
- **Security Group** with SSH + HTTP + HTTPS rules
- **SSH key pair** for secure access
- **Elastic IP** for static public address
- **S3 bucket** for Terraform remote state (optional)

All infrastructure is defined as code — reproducible, version-controlled, and destroyable in seconds.

---

## Architecture

```
┌─────────────────────────────────────────────────┐
│                    AWS Cloud                     │
│                                                  │
│  ┌────────────────────────────────────────────┐  │
│  │              VPC  10.0.0.0/16              │  │
│  │                                            │  │
│  │  ┌──────────────────────────────────────┐  │  │
│  │  │       Public Subnet 10.0.1.0/24      │  │  │
│  │  │                                      │  │  │
│  │  │   ┌──────────────────────────────┐   │  │  │
│  │  │   │     EC2  (t2.micro)          │   │  │  │
│  │  │   │     Ubuntu 22.04 + Docker    │   │  │  │
│  │  │   │     Elastic IP attached      │   │  │  │
│  │  │   └──────────────────────────────┘   │  │  │
│  │  │                                      │  │  │
│  │  └──────────────────────────────────────┘  │  │
│  │                    │                       │  │
│  │           Internet Gateway                 │  │
│  └────────────────────┼───────────────────────┘  │
│                       │                          │
└───────────────────────┼──────────────────────────┘
                        │
                    Internet
                        │
                   You (SSH/HTTP)
```

---

## Prerequisites

1. **AWS Account** with Free Tier ([aws.amazon.com/free](https://aws.amazon.com/free/))
2. **AWS CLI** installed and configured
3. **Terraform** ≥ 1.7 installed
4. **SSH key pair** (will be generated if you don't have one)

---

## Quick Start

### 1. Install tools

```bash
# Install Terraform (Ubuntu/WSL2)
sudo apt-get update && sudo apt-get install -y gnupg software-properties-common

wget -O- https://apt.releases.hashicorp.com/gpg | \
  gpg --dearmor | sudo tee /usr/share/keyrings/hashicorp-archive-keyring.gpg > /dev/null

echo "deb [signed-by=/usr/share/keyrings/hashicorp-archive-keyring.gpg] \
  https://apt.releases.hashicorp.com $(lsb_release -cs) main" | \
  sudo tee /etc/apt/sources.list.d/hashicorp.list

sudo apt-get update && sudo apt-get install terraform

# Verify
terraform --version

# Install AWS CLI
curl "https://awscli.amazonaws.com/awscli-exe-linux-x86_64.zip" -o "awscliv2.zip"
unzip awscliv2.zip
sudo ./aws/install

# Configure AWS credentials
aws configure
# → AWS Access Key ID:     (from IAM console)
# → AWS Secret Access Key: (from IAM console)
# → Default region:        eu-central-1
# → Output format:         json
```

### 2. Clone and configure

```bash
git clone https://github.com/maltego-net/terraform-aws-infrastructure.git
cd terraform-aws-infrastructure

# Generate SSH key (if you don't have one)
ssh-keygen -t ed25519 -f ~/.ssh/aws-key -N ""

# Copy example variables
cp terraform.tfvars.example terraform.tfvars

# Edit terraform.tfvars with your values
nano terraform.tfvars
```

### 3. Deploy

```bash
# Initialize Terraform (downloads AWS provider)
terraform init

# Preview what will be created
terraform plan

# Deploy infrastructure
terraform apply
# Type "yes" when prompted

# Get your server IP
terraform output
```

### 4. Connect

```bash
# SSH into your new server
ssh -i ~/.ssh/aws-key ubuntu@$(terraform output -raw server_ip)

# Verify Docker is running
docker --version
docker ps
```

### 5. Destroy (when done — IMPORTANT to avoid charges!)

```bash
terraform destroy
# Type "yes" — everything is deleted, no more charges
```

---

## Project Structure

```
terraform-aws-infrastructure/
├── main.tf                    # EC2 instance + Elastic IP
├── vpc.tf                     # VPC, subnet, internet gateway, route table
├── security.tf                # Security group (firewall rules)
├── variables.tf               # Input variable definitions
├── outputs.tf                 # Output values (IP, instance ID)
├── providers.tf               # AWS provider configuration
├── userdata.sh                # Bootstrap script (installs Docker)
├── terraform.tfvars.example   # Example variable values
├── .gitignore                 # Ignore state files and secrets
└── README.md
```

---

## Key Terraform Commands

| Command | What it does |
|---|---|
| `terraform init` | Downloads providers, initializes backend |
| `terraform plan` | Shows what will change (dry run) |
| `terraform apply` | Creates/updates infrastructure |
| `terraform destroy` | Deletes everything |
| `terraform output` | Shows output values |
| `terraform state list` | Lists all managed resources |
| `terraform fmt` | Auto-formats .tf files |
| `terraform validate` | Checks syntax |

---

## Cost

This project uses **AWS Free Tier** eligible resources:

| Resource | Free Tier | Monthly cost if exceeded |
|---|---|---|
| EC2 t2.micro | 750 hrs/month free (12 months) | ~$8.50/month |
| EBS (8GB) | 30GB free | ~$0.80/month |
| Elastic IP | Free when attached to running instance | $3.60/month if detached |
| Data transfer | 100GB/month free | ~$0.09/GB |

⚠️ **Always run `terraform destroy` when you're done experimenting.** Don't leave resources running overnight unless intentional.

---

## What I learned building this

- Infrastructure as Code eliminates "works on my machine" for servers
- Terraform state management is critical — never edit .tfstate manually
- Security Groups are AWS's firewall — default deny all, explicit allow
- User data scripts run once on first boot — perfect for bootstrapping
- `terraform plan` before `terraform apply` — always preview changes

---

## Next steps

- [ ] Add Terraform remote state (S3 backend)
- [ ] Add multiple environments (staging / production)
- [ ] Add RDS database instance
- [ ] Integrate with GitHub Actions for automatic deploys
- [ ] Add Ansible for post-provisioning configuration

---

## License

MIT © 2025 [maltego-net](https://github.com/maltego-net)
