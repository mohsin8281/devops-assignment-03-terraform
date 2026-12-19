variable "aws_region" { type = string, default = "us-east-1" }
variable "project_name" { type = string, default = "mohsin-devops-a03" }
variable "ec2_ami_id" {
  description = "Use an AMI ID valid in your selected region"
  type = string
  default = "ami-0c02fb55956c7d316"
}
variable "ec2_instance_type" { type = string, default = "t2.micro" }
variable "db_instance_class" { type = string, default = "db.t3.micro" }
variable "db_name" { type = string, default = "assignmentdb" }
variable "db_username" { type = string, default = "adminuser" }
variable "db_password" { type = string, sensitive = true }
variable "s3_bucket_name" {
  description = "Globally unique lowercase bucket name"
  type = string
}
variable "admin_cidr" {
  description = "Your public IP in CIDR format, e.g. 198.51.100.10/32"
  type = string
}
