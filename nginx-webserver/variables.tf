variable "ami_id" {
  description = "AMI ID for EC2"
  type        = string
  default     = "ami-0388e3ada3d9812da" #ubuntu 
}

variable "aws_region" {
  description = "AWS region to deploy resources"
  type        = string
  default     = "ap-south-1"
}

variable "project_name" {
  description = "Name prefix for resources"
  type        = string
  default     = "nginx-demo"
}

variable "server_name" {
  description = "Server name for resources"
  type        = string
  default     = "nginx-server"
}

variable "instance_type" {
  description = "EC2 instance type"
  type        = string
  default     = "t3.micro"
}

