# DevOps Assignment 03 — Terraform Practice

**Student:** Muhammad Mohsin Ali  
**Roll No:** 181  
**Course:** DevOps

## Objective
Provision an EC2 instance, a MySQL RDS database, and an S3 bucket using Terraform.

## Requirements
- AWS account with permissions to create EC2, RDS, VPC security groups and S3.
- AWS CLI configured (`aws configure`).
- Terraform installed.

## Configure
Create a local `terraform.tfvars` file (do not upload it to GitHub):
```hcl
s3_bucket_name = "mohsin-devops-a03-unique-2026"
admin_cidr = "YOUR_PUBLIC_IP/32"
```
Set the database password in PowerShell:
```powershell
$env:TF_VAR_db_password = "Use-A-Strong-Unique-Password"
```
Update the AMI ID in `variables.tf` if it is not valid in your AWS region.

## Deploy
Run in this folder:
```bash
terraform init
terraform fmt
terraform validate
terraform plan
terraform apply
```
Review the plan and type `yes` only if you approve creating resources.

## Expected resources
- EC2 Linux instance with SSH limited to your administrator IP.
- Private MySQL RDS instance; port 3306 is allowed only from the EC2 security group.
- S3 bucket with public access blocked.

## Evidence required
Take real screenshots of successful `terraform init`, `terraform validate`, `terraform plan`, `terraform apply`, and the EC2, RDS and S3 resources in AWS Console. Do not use fabricated screenshots.

## GitHub submission
Create a public repository and upload the `.tf` files and README. Do not upload passwords, `terraform.tfvars`, `.terraform/` or state files.

Repository URL: **PASTE YOUR PUBLIC GITHUB REPOSITORY URL HERE**

## Cost and cleanup
AWS EC2/RDS resources may incur charges. Check pricing and eligibility before applying. After collecting screenshots, run:
```bash
terraform destroy
```
Type `yes` to remove the resources.
