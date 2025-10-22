# 📚 EpicBook Production Deployment

This project automates the end-to-end deployment of the EpicBook web application using separate **Web** and **Database** VMs on AWS. It leverages **Terraform** for infrastructure provisioning and **Ansible** for software configuration and application deployment.

---

## 🚀 Project Overview

- **App**: EpicBook — a Node.js + MySQL MVC web application
- **Infrastructure**: 2 EC2 instances (Web + DB) on AWS
- **Provisioning**: Terraform
- **Configuration Management**: Ansible
- **AMI Strategy**:
  - Web VM: Amazon Linux 2023
  - DB VM: Amazon Linux 2

---

## 🧱 Architecture

Web VM (EC2) - Amazon Linux 2023, Node.js + Nginx, EpicBook App
DB VM (EC2) - Amazon Linux 2, MariaDB Server, MySQL Schema + Data


---

## 📦 Components

### 1. Terraform (in `/terraform`)
- Provisions:
  - VPC, Subnets, Route Tables
  - Security Groups (Web ↔ DB access)
  - EC2 Instances:
    - Web VM (Amazon Linux 2023)
    - DB VM (Amazon Linux 2)
- Outputs:
  - Web VM Public IP
  - DB VM Private IP

### 2. Ansible (in `/ansible`)
- Configures:
  - **Web VM**:
    - Installs Node.js via NVM
    - Deploys EpicBook app from GitHub
    - Installs and configures Nginx as a reverse proxy
    - Creates a systemd service for app auto-start
  - **DB VM**:
    - Installs and configures MariaDB
    - Creates `bookstore` database
    - Imports schema and seed data
    - Grants remote access to Web VM
- Uses `community.mysql` collection for DB user management

---

## 🛠️ Prerequisites

- AWS CLI configured with appropriate IAM permissions
- Terraform ≥ 1.5
- Ansible ≥ 2.14
- Python 3 + pip
- SSH key pair for EC2 access
- Ansible Galaxy collection:
  ```bash
  ansible-galaxy collection install -r requirements.yml

Directory Structure
epicbook-prod/
├── terraform/                # Terraform infrastructure code
├── ansible/                  # Ansible roles and playbooks
│   ├── roles/
│   ├── site.yml
│   └── requirements.yml
├── inventory/                # Ansible inventory file
├── deploy.sh                 # Wrapper script to install collections and run playbook
└── README.md                 # You're here!

**Please note:**
We need to run the below after running the Terraform main.tf file and before running the ansible playbook (after updating the inventory file).
cd epicbook-prod/ansible
bash deploy.sh

⚙️ Deployment Steps
1. Provision Infrastructure
cd terraform
terraform init
terraform apply

Take note of the output IPs for the Web and DB VMs.

2. Update Ansible Inventory
Edit inventory/hosts:
[web]
<web_public_ip>

[db]
<db_private_ip>

3. Deploy Application
cd epicbook-prod/ansible
bash deploy.sh

This will:

Install required Ansible collections
Run the full playbook to configure both VMs
Deploy and start the EpicBook app

🌐 Access the App
Once deployed, open your browser and visit:
http://<web_public_ip>
EpicBook homepage should be served via Nginx.

🧪 Health Checks
App should be listening on port 8080 internally

Nginx should be running on port 80

MySQL should be accessible from the Web VM on port 3306

🧰 Troubleshooting Tips
If you see a 502 Bad Gateway:

Ensure the app is running (sudo systemctl status epicbook)

Check that the DB host allows remote connections from the Web VM

Use journalctl -u epicbook to view app logs

Use curl http://localhost:8080 on the Web VM to test app response

📌 Notes
The Web and DB VMs use different AMIs to simulate real-world heterogeneity:

Web: Amazon Linux 2023 (for modern Node.js support)

DB: Amazon Linux 2 (for MariaDB compatibility)

The playbook handles all software installation, configuration, and service management

Remote DB access is granted automatically using Ansible’s community.mysql collection

