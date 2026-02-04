# Terraform EC2 Strapi Deployment

This project provisions an AWS EC2 instance using Terraform with a modular structure, generates and manages an SSH `.pem` key via Terraform, and deploys a Strapi application on the EC2 instance using Docker.

---

## Architecture Overview

- Infrastructure is provisioned using Terraform (IaC)
- Modular Terraform structure is used for better reusability
- SSH key pair (`.pem`) is generated and managed by Terraform
- EC2 instance runs Ubuntu
- Docker is installed using user_data
- Strapi application is deployed as a Docker container

---

## Project Structure

terraform-strapi-ec2/
├── modules/
│   ├── ec2/
│   │   ├── main.tf
│   │   ├── variables.tf
│   │   └── outputs.tf
│   └── keypair/
│       ├── main.tf
│       ├── variables.tf
│       └── outputs.tf
├── main.tf
├── variables.tf
├── outputs.tf
├── provider.tf
├── terraform.tfvars
└── README.md

---

## Prerequisites

- AWS account
- IAM user with EC2 permissions
- AWS CLI configured (`aws configure`)
- Terraform >= 1.0
- Git

---

## Terraform Modules

### Keypair Module
- Generates an RSA private key using the Terraform TLS provider
- Creates an AWS key pair
- Stores the private key locally as a `.pem` file
- SSH key lifecycle is fully managed by Terraform

### EC2 Module
- Provisions an EC2 instance
- Creates and attaches a security group
- Allows SSH (22) and Strapi (1337) access
- Installs Docker using user_data

---

## Deployment Steps

1. Initialize Terraform  
   terraform init

2. Review the execution plan  
   terraform plan

3. Apply the configuration  
   terraform apply

---

## Accessing the EC2 Instance

After successful deployment, Terraform outputs the EC2 public IP.

Set correct permissions for the PEM file:

chmod 400 strapi-key.pem

SSH into the EC2 instance:

ssh -i strapi-key.pem ubuntu@<EC2_PUBLIC_IP>

---

## Running Strapi

Run Strapi using Docker:

docker run -d \
  -p 1337:1337 \
  --name strapi \
  strapi/strapi

Access Strapi in the browser:

http://<EC2_PUBLIC_IP>:1337

---


## Cleanup

To destroy all provisioned resources:

terraform destroy

---

## Notes

- This project follows Terraform best practices
- Modular design makes the setup reusable and scalable
- All infrastructure resources are managed using Infrastructure as Code
