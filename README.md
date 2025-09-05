# Create S3 Buckets with Terraform

**Project Link:** [View Project](http://learn.nextwork.org/projects/aws-devops-terraform1)

**Author:** Manish Sharma  
**Email:** manishsharma7@hotmail.com

---

![Image](http://learn.nextwork.org/elated_cyan_peaceful_duck/uploads/aws-devops-terraform1_9i0j1k2l)

---

## Introducing Today's Project!

In this project, I will demonstrate how to install and configure Terraform to manage cloud resources efficiently.

The goal is to gain hands-on experience with Infrastructure as Code (IaC) while working with AWS S3 buckets.

Here’s what I’ll cover:
🔑 Configure AWS credentials securely in the terminal.
🪣 Create and manage S3 buckets using Terraform.
💎 Upload files to S3 directly through Terraform automation.

### Tools and concepts

In this project, I used AWS S3 to create and manage cloud storage buckets, Terraform to define and provision infrastructure as code, and the AWS CLI to configure credentials and verify resources. Through this experience, I learned key concepts such as Infrastructure as Code (IaC), which allows managing cloud resources through code instead of manual setup, and the Terraform workflow, understanding the importance of running init, plan, and apply in sequence. I also gained hands-on experience in resource management, including creating buckets, uploading objects, enabling versioning and encryption, and blocking public access. Additionally, I learned how to structure Terraform configurations in modular blocks for readability and maintainability, and how automation via code ensures infrastructure is reproducible and consistent.

### Project reflection

This project took me approximately 1–2 hours to complete. The most challenging part was figuring out the proper configuration to block all public access while ensuring the bucket and its objects were accessible as needed. It was most rewarding to see my S3 bucket created automatically through Terraform, with all settings applied correctly, and to successfully upload a file using code—knowing that the entire process is repeatable and automated.

I chose to do this project today because I wanted to gain hands-on experience with Terraform and understand how to manage AWS infrastructure using code, which is an essential skill for cloud engineering. Something that would make learning with NextWork even better is more guided examples of real-world scenarios, such as multi-resource deployments and automation workflows, to help connect theory with practical applications.

---

## Introducing Terraform

Terraform is an open-source Infrastructure as Code (IaC) tool that lets me define cloud resources—like servers, databases, and networks—in simple configuration files. Instead of setting things up manually, Terraform uses these files as a blueprint to automatically build and manage infrastructure across major cloud providers such as AWS, Azure, and Google Cloud.

Terraform is one of the most popular tools for Infrastructure as Code (IaC).
IaC is the practice of describing your cloud setup—like servers, storage, and networks—in plain text files instead of manually configuring them in a web console. When you run these files, the cloud builds everything exactly as written. Since the setup lives in code, you can version-control it, share it with teammates, and recreate environments consistently whenever needed.

erraform uses configuration files to define the infrastructure you want to create. These files are written in HashiCorp Configuration Language (HCL), which is both human-readable and machine-friendly.

The main.tf file is usually the primary configuration file where you describe your cloud resources—such as servers, storage, and networks. Terraform reads this file as the blueprint for building and managing your infrastructure.

![Image](http://learn.nextwork.org/elated_cyan_peaceful_duck/uploads/aws-devops-terraform1_9i0j1k2l)

---

## Configuration files

The configuration is structured in blocks, each serving a specific purpose.

The advantage of structuring the configuration this way is that it keeps the code modular, readable, and reusable. Each resource is clearly defined, making it easier to manage, update, and version-control the infrastructure.

### My main.tf configuration has three blocks

The first block (provider "aws") indicates which cloud provider Terraform will use and specifies the region where resources will be created.

The second block (resource "aws_s3_bucket") provisions the S3 bucket itself, including its unique name.

The third block (resource "aws_s3_bucket_public_access_block") manages the bucket’s public access settings, ensuring that all public access is blocked and the bucket follows AWS security best practices.

![Image](http://learn.nextwork.org/elated_cyan_peaceful_duck/uploads/aws-devops-terraform1_ljvh9876)

---

## Customizing my S3 Bucket

For my project extension, I visited the official Terraform documentation to deepen my understanding of S3 bucket configuration and best practices. The documentation shows how to define S3 buckets, manage their settings, and enforce security features like blocking public access.

I chose to customize my bucket by adding tags because they help me organize and identify my resources easily, especially when managing multiple buckets or projects.

When I launch my bucket, I can verify my customization by checking the tags in the AWS S3 console or by using AWS CLI commands to list the bucket’s tags.

![Image](http://learn.nextwork.org/elated_cyan_peaceful_duck/uploads/aws-devops-terraform1_ffe757cd3)

---

## Terraform commands

I ran terraform init to initialize my Terraform working directory. This command downloads the necessary provider plugins, sets up the backend (if configured), and prepares Terraform to manage the infrastructure defined in my configuration files.

Next, I ran terraform plan to preview the changes Terraform would make to my AWS environment without actually applying them. This step helps ensure that my configuration is correct and that no unintended resources will be created.

I encountered an authentication error, which occurred because my AWS credentials were not properly configured in the terminal.

![Image](http://learn.nextwork.org/elated_cyan_peaceful_duck/uploads/aws-devops-terraform1_3g4h5i6j)

---

## AWS CLI and Access Keys

When I tried to plan my Terraform configuration, I received an error message that said “Error: No valid AWS credentials found”. This happened because my AWS access keys were not configured in the terminal, so Terraform couldn’t authenticate with my AWS account.

To resolve my error, first I installed the AWS CLI, which is a command-line tool that allows me to interact with AWS services directly from the terminal.

I set up AWS access keys to securely authenticate Terraform  with my AWS account. This allows me to provision and manage AWS resources directly from my terminal without needing to log in to the AWS console each time.

![Image](http://learn.nextwork.org/elated_cyan_peaceful_duck/uploads/aws-devops-terraform1_7j8k9l0m)

---

## Lanching the S3 Bucket

I ran terraform apply to create the AWS resources defined in my Terraform configuration, including my S3 bucket.

Running terraform apply affects my AWS account by provisioning real resources exactly as specified in the configuration files. This means Terraform will create the bucket, apply its settings (like blocking public access and adding tags), and make it available in my AWS environment.

The sequence of running terraform init, terraform plan, and terraform apply is crucial because each step builds on the previous one.

- terraform init sets up the working directory and downloads required provider plugins.
- terraform plan previews the changes Terraform will make, helping me catch mistakes before they affect my AWS account.
- terraform apply actually creates or updates the resources.

Following this sequence ensures that my infrastructure is provisioned correctly, safely, and predictably.

![Image](http://learn.nextwork.org/elated_cyan_peaceful_duck/uploads/aws-devops-terraform1_1q2w3e4r)

---

## Uploading an S3 Object

I created a new resource block to upload a file to my S3 bucket using Terraform.

```bash
resource "aws_s3_object" "image" {
  bucket = aws_s3_bucket.my_bucket.id # Reference the bucket ID
  key    = "terraform.png" # Path in the bucket
  source = "terraform.png" # Local file path
}
```

We need to run terraform apply again because I added a new resource block to upload a file to my S3 bucket. Running the command ensures that Terraform creates the new resource and updates my AWS environment to match the latest configuration.

To validate that I’ve updated my configuration successfully, I check the S3 bucket in the AWS console to confirm that the file terraform.png has been uploaded.

![Image](http://learn.nextwork.org/elated_cyan_peaceful_duck/uploads/aws-devops-terraform1_9o0p1a2s)

---

---
# Technical Notes:

Step 1: Download Terraform, Extract file and Install Terraform in MacOS

Link: https://developer.hashicorp.com/terraform/downloads

```bash
cd Downloads/folder_name
sudo mv terraform /usr/local/bin/
terraform version
```

Step 2: 



Step 3: Set up your Terraform project

- make a directory where the project will be stored

```bash
mkdir ~/Desktop/terraform-project
cd ~/Desktop/terraform-project
pwd
```

- Create main.tf

```bash
touch main.tf
```

- Add Terraform code to main.tf (below example is using teminal but VS Code can be used)
```bash
cat << EOF > main.tf
provider "aws" {
  region = "ap-southeast-2"
}

resource "aws_s3_bucket" "my_bucket" {
  bucket = "lab-manishsharma-7"                                   # Make sure this bucket name is globally unique
  tags = {                                                        # create Tags for the Resrouce  
    Name        = "MySecureBucket"
    Environment = "Dev"
    Project     = "TerraformProject"
  }
}

resource "aws_s3_bucket_public_access_block" "my_bucket_public_access_block" {
  bucket = aws_s3_bucket.my_bucket.id

  block_public_acls       = true
  ignore_public_acls      = true
  block_public_policy     = true
  restrict_public_buckets = true
}
resource "aws_s3_object" "image" {                                # Adds a file in the bucket
  bucket = aws_s3_bucket.my_bucket.id # Reference the bucket ID
  key    = "terraform.png" # Path in the bucket
  source = "terraform.png" # Local file path
}

EOF
```

Step 4: Initialize Terraform

```bash
terraform init
```

Step 5: Plan Terraform configuration

```bash
terraform plan
```

**Additional Step if Authentication error**

Step a : install AWS

**MacOS**
```bash
curl "https://awscli.amazonaws.com/AWSCLIV2.pkg" -o "AWSCLIV2.pkg"
sudo installer -pkg AWSCLIV2.pkg -target /

aws --version
```

**Windows**
In Powershell
```bash
Invoke-WebRequest -Uri "https://awscli.amazonaws.com/AWSCLIV2.msi" -OutFile "AWSCLIV2.msi"
Start-Process msiexec.exe -ArgumentList "/i AWSCLIV2.msi" -Wait

aws --version
```

**Linux**
```bash
curl "https://awscli.amazonaws.com/awscli-exe-linux-x86_64.zip" -o "awscliv2.zip"
unzip awscliv2.zip
sudo ./aws/install

aws --version
```

Step b: Configure AWS CLI
```bash
aws configure
```
- Enter the details (Get the key from IAM)


Step 6: Try the Plan stage again

```bash
cd ~/Desktop/terraform-project

terraform init
terraform plan

```

Step 7: Apply Terraform configuration.

```bash
terraform apply

Yes
```