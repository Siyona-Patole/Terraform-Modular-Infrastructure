Terraform AWS VPC + EC2 (Apache) — Modular Infrastructure 🚀

This project demonstrates how to build a 2-tier AWS architecture using Terraform modules.
It provisions a Virtual Private Cloud (VPC) with public & private subnets, deploys a web server with Apache in the public subnet, and a database instance in the private subnet — all wired together using Internet Gateway, NAT Gateway, Route Tables, and Security Groups.

The project is modular, reusable, and production-style — designed to showcase Infrastructure as Code (IaC) best practices.



📊 Architecture Overview

⦁	VPC (10.0.0.0/16) – isolated network environment
⦁	Public Subnet (10.0.1.0/24) – hosts the web server with Apache
⦁	Private Subnet (10.0.2.0/24) – hosts the database server (no public IP)
⦁	Internet Gateway (IGW) – inbound/outbound internet for the public subnet
⦁	NAT Gateway (optional) – outbound internet for the private subnet
⦁	Route Tables – control traffic between subnets & internet
⦁	Security Groups – Web SG allows HTTP/SSH, DB SG allows traffic only from Web SG
⦁	EC2 Instances:
	Web Server: Apache auto-installed via user_data.sh
	DB Server: in private subnet, no internet access, only reachable from Web SG


🧱 Project Structure

terraform-vpc-ec2-apache-modular/
├── main.tf                 # Root config (calls modules)
├── versions.tf             # Terraform + provider requirements
├── provider.tf             # AWS provider
├── variables.tf            # Input variables
├── outputs.tf              # Output values
├── user-data.sh            # Bootstrap script (installs Apache + HTML page)
├── README.md
│
├── modules/                # Reusable modules
   ├── vpc/                # VPC, subnets, routing, IGW, NAT
   │   ├── main.tf
   │   ├── variables.tf
   │   └── outputs.tf
   ├── security/           # Security Groups
   │   ├── main.tf
   │   ├── variables.tf
   │   └── outputs.tf
   └── ec2/                # EC2 Web + DB servers
       ├── main.tf
       ├── variables.tf
       └── outputs.tf


📜 How It Works

1.	VPC Module
⦁	Creates a new VPC with public & private subnets
⦁	Attaches Internet Gateway (IGW)
⦁	Optionally provisions NAT Gateway (for private subnet outbound traffic)
⦁	Configures public & private route tables

2. Security Module
⦁	Web SG: Allows inbound HTTP (80) and SSH (22)
⦁	DB SG: Only allows inbound traffic from Web SG on port 3306 (example DB rule)

3. EC2 Module
⦁	Web Instance:
⦁	Launched in public subnet
⦁	Public IP assigned
⦁	Apache installed & custom HTML page deployed via user_data.sh
⦁	DB Instance:
⦁	Launched in private subnet
⦁	No public IP
⦁	Accessible only from Web SG



📋 Prerequisites

⦁	Terraform >= 1.6
⦁	AWS Account with access keys configured (aws configure)
⦁	Existing Key Pair in AWS (if you want SSH access — set key_name)
⦁	Linux/macOS/WSL environment (recommended)



⚙️ Usage

1.	Clone the repo

git clone https://github.com/<your-username>/terraform-vpc-ec2-apache-modular.git
cd terraform-vpc-ec2-apache-modular


2. Copy variables file

cp terraform.tfvars.example terraform.tfvars


3. Edit terraform.tfvars (update region, key_name, CIDRs if needed)


4. Deploy infrastructure

terraform init
terraform validate
terraform plan
terraform apply -auto-approve


5. Access Web Server
After apply, Terraform will print:

⦁	web_public_ip → Open in browser → Apache welcome page
⦁	web_public_dns → Alternative DNS access


6. Destroy infrastructure

terraform destroy -auto-approve



🔑 Key Variables

| Variable             | Description                                          | Default         |
| -------------------- | ---------------------------------------------------- | --------------- |
| `aws_region`         | AWS region to deploy                                 | `ap-south-1`    |
| `project_name`       | Project prefix for resource naming                   | `terraform` |
| `enable_nat_gateway` | Toggle NAT Gateway (saves cost if false)             | `true`          |
| `ami_id_override`    | Provide custom AMI (otherwise auto-discovers Ubuntu) | `""`            |
| `instance_type`      | EC2 instance type                                    | `t2.micro`      |
| `key_name`           | Existing AWS key pair (for SSH)                      | `null`          |
| `ssh_cidr`           | CIDR allowed for SSH (restrict to your IP)           | `0.0.0.0/0`     |
| `allow_http`         | Allow HTTP traffic to web SG                         | `true`          |



📤 Outputs

⦁	vpc_id → ID of the VPC
⦁	web_public_ip → Public IP of web server
⦁	web_public_dns → DNS name of web server
⦁	db_private_ip → Private IP of DB server



🧠 Key Learnings & Interview Value

This project demonstrates:

⦁	Modular Terraform design (reusable VPC, Security, EC2 modules)
⦁	Networking in AWS (public/private subnets, IGW, NAT, routing)
⦁	Access control via security groups
⦁	Bootstrapping EC2 with user_data
⦁	Outputs & Variables for clean configuration
⦁	Cost-aware design with optional NAT Gateway


⚠️ Cost Warning

⦁	NAT Gateway incurs hourly + data transfer charges.
⦁	If just testing, set:

 hcl:

enable_nat_gateway = false


in your terraform.tfvars.


📌 Next Steps / Extensions

⦁	Add RDS instead of EC2 for DB
⦁	Add Load Balancer (ALB) for web tier
⦁	Integrate with S3 + CloudFront for static hosting
⦁	Use remote backend (S3 + DynamoDB) for state mgmt in teams