# Automated DB Backup and Restore Pipeline

## 📌 Project Overview
This project provisions a highly available cloud infrastructure and automates the continuous backup of a MySQL database. It utilizes Infrastructure as Code (IaC) to deploy resources and a CI/CD pipeline to ensure data is securely backed up to object storage on a scheduled basis, minimizing data loss and recovery time objectives (RTO).

## 🏗️ Architecture & Tech Stack
* **Cloud Provider:** Amazon Web Services (AWS)
* **Infrastructure as Code (IaC):** Terraform
* **Database:** AWS RDS (MySQL)
* **Storage:** AWS S3
* **CI/CD Automation:** GitHub Actions
* **Scripting:** Bash / MySQL CLI

## 🚀 Features
* **Automated Provisioning:** VPC, Security Groups, RDS instances, and S3 buckets are deployed via Terraform.
* **Scheduled Backups:** GitHub Actions triggers a cron job every midnight to execute a database dump.
* **On-Demand Backups:** Manual workflow dispatch enabled for immediate, out-of-band backups.
* **Secure Storage:** Backup `.sql` files are dynamically named with timestamps and securely transferred to AWS S3.
* **Credential Management:** All sensitive database credentials and AWS keys are securely managed via GitHub Secrets.

## 🛠️ Setup and Installation

### Prerequisites
* AWS CLI configured locally.
* Terraform installed.
* A GitHub account and Git installed locally.

### 1. Infrastructure Deployment (Terraform)
1. Navigate to the `terraform/` directory.
2. Initialize the backend: `terraform init`
3. Review the execution plan: `terraform plan`
4. Deploy the infrastructure: `terraform apply -auto-approve`

### 2. Pipeline Configuration
Ensure the following secrets are added to your GitHub Repository (**Settings > Secrets and variables > Actions**):
* `AWS_ACCESS_KEY_ID`
* `AWS_SECRET_ACCESS_KEY`
* `DB_HOST` (Your RDS Endpoint)
* `DB_PASSWORD`
* `S3_BUCKET_NAME`

### 3. Execution
The backup pipeline will run automatically at midnight. To trigger it manually:
1. Go to the **Actions** tab in this repository.
2. Select **Automated Database Backup**.
3. Click **Run workflow**.

## 🧹 Teardown
To prevent ongoing cloud charges, destroy the infrastructure when not in use:
```bash
terraform destroy -auto-approve