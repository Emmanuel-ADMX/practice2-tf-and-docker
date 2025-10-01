# DevOps Terraform and Docker Practice 2

> Author: Emmanuel Romero
> | Last review: 9/29/2025

This project demonstrates the integration of Terraform and Docker for AWS infrastructure provisioning and container deployment.

## Project Goals

The project implements two main tasks:

1. **EC2 Module with Dockerized NGINX** - Deploy an EC2 instance that runs a containerized NGINX server with custom content
2. **EC2 and S3 Integration** - Create a second EC2 instance that pulls Docker images and uploads them to S3 storage

## Repository Structure

### Core Terraform Files

- `main.tf` - Main infrastructure configuration
- `variables.tf` - Variable definitions
- `terraform.tfvars` - Variable values
- `providers.tf` - AWS provider configuration
- `output.tf` - Output values
- `ec2_iam_role.tf` - IAM role configuration for the second EC2 instance

### Modules

- **`modules/ec2_instance/`** - Reusable EC2 instance module with Docker support
- **`modules/s3_bucket/`** - S3 bucket provisioning module

### Docker Configuration

- **`docker/`** - Contains Dockerfile and custom index.html for NGINX container
  - `Dockerfile` - NGINX container configuration
  - `index.html` - Custom webpage with "This is DevOps Terraform and Docker HandsOn" message

### User Data Scripts

- `userdata_run_nginx.sh` - Script to install Docker and run NGINX container
- `userdata_pull_save_upload.sh` - Script to pull Docker images, save as tar, and upload to S3

### Reference Files

- **`iam-policies/`** - Reference IAM policies used for AWS profile configuration (not used by Terraform)
  - `ec2CorePolicy.json` - EC2 permissions
  - `iamPolicy.json` - IAM permissions
  - `s3Policy.json` - S3 permissions

## Implementation Details

### Task 1: EC2 Module with Dockerized NGINX

- Provisions EC2 instance using the `ec2_instance` module
- Configures security group for HTTP access from specific IP
- Deploys custom NGINX container via user data script
- Builds and pushes Docker image to Docker Hub

### Task 2: EC2 and S3 Integration

- Creates S3 bucket using the `s3_bucket` module
- Launches second EC2 instance with IAM role for S3 write permissions
- Pulls Docker image from Docker Hub, saves as tar file, and uploads to S3

## Usage

1. Configure AWS credentials and update `terraform.tfvars`
2. Provide required variables `vpc_id` and `laptop_ip_cidr` via CLI or the `.tfvars` file (included in gitignore). Also check for the availability of the Docker image, if needed, build and push a new image to Docker Hub (update the corresponding variable)
3. Make sure the bucket name (default value located in the `variables.tf` file) is unique
4. Initialize Terraform: `terraform init`
5. Plan deployment: `terraform plan`
6. Apply configuration: `terraform apply`

The infrastructure will create the necessary EC2 instances, S3 bucket, and associated resources for the Docker and AWS integration demonstration.
