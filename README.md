# Terraform AWS NGINX Web Server Module

A reusable Terraform module that provisions an AWS EC2 instance with NGINX automatically installed and configured using User Data.

This project was created as part of my Terraform learning journey to understand module development, variables, outputs, and reusable infrastructure design.

## Features

* Creates an AWS EC2 instance
* Creates a Security Group for HTTP and SSH access
* Automatically installs and starts NGINX
* Deploys a custom landing page using User Data
* Exposes useful outputs such as Instance ID, Public IP, and Public DNS
* Designed as a reusable Terraform module

## Module Structure

```text
modules/
└── nginx-webserver
    ├── main.tf
    ├── variables.tf
    └── outputs.tf
```

## Resources Created

* aws_instance
* aws_security_group

## Inputs

| Name          | Description                               |
| ------------- | ----------------------------------------- |
| ami_id        | AMI ID used for the EC2 instance          |
| instance_type | EC2 instance type                         |
| server_name   | Name tag applied to the instance          |
| key_name      | Existing AWS key pair used for SSH access |

## Outputs

| Name        | Description         |
| ----------- | ------------------- |
| instance_id | EC2 Instance ID     |
| public_ip   | Public IP address   |
| public_dns  | Public DNS hostname |

## How It Works

1. Terraform creates a Security Group allowing:

   * HTTP (80)
   * SSH (22)

2. Terraform launches an EC2 instance.

3. User Data executes during boot:

   * Updates packages
   * Installs NGINX
   * Creates a custom landing page
   * Starts and enables the NGINX service

4. Terraform returns useful instance information through outputs.

## Future Improvements

* Example configurations
* Custom VPC and subnet support
* Elastic IP support
* HTTPS/SSL support
* NGINX reverse proxy configuration
* CloudWatch monitoring
* AWS Systems Manager (SSM) integration

## Learning Objectives

This project helped me practice:

* Terraform Modules
* Variables and Outputs
* AWS EC2
* AWS Security Groups
* User Data
* Infrastructure as Code (IaC)

## Status

🚧 Work in Progress

Example configurations and additional features will be added in future updates.

