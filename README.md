# 🚀 Terraform AWS Lab — VPC + EC2 Modules

> **Digilians — AI-Based Software Development Specialized Diploma**

---

## 📋 Overview

This project provisions a complete AWS infrastructure using **Terraform modules**, covering a VPC with full networking setup and an EC2 web server running Apache — all managed as reusable, modular code.

### What Gets Deployed

| Resource | Details |
|---|---|
| VPC | Custom CIDR `10.0.0.0/16`, DNS support + hostnames enabled |
| Internet Gateway | Attached to the VPC for public internet access |
| Public Subnet | `10.0.1.0/24` with auto-assigned public IPs |
| Route Table | Default route `0.0.0.0/0` via the Internet Gateway |
| Route Table Association | Links the public subnet to the route table |
| Security Group | Inbound HTTP (80) + SSH (22), all outbound allowed |
| EC2 Instance | Latest Amazon Linux 2 AMI, Apache installed via user data |

> **Total: 7 resources** provisioned across 2 modules.

---

## 🗂️ Project Structure

```
terraform-lab/
├── main.tf              # Root module — calls VPC and EC2 modules
├── variables.tf         # Root-level variable declarations
├── outputs.tf           # Root-level outputs (website_url, instance_id, vpc_id)
├── provider.tf          # AWS provider — hashicorp/aws v6.49.0
├── backend.tf           # Local backend (terraform.tfstate)
├── dev.tfvars           # Dev environment values (t3.micro, us-east-1)
├── prod.tfvars          # Prod environment values (t3.small, 172.40.0.0/16)
└── modules/
    ├── vpc/
    │   ├── main.tf      # VPC, IGW, Subnet, Route Table + Association
    │   ├── variables.tf # project_name, environment, vpc_cidr, subnet_cidr, tags
    │   └── outputs.tf   # Exports: vpc_id, subnet_id
    └── ec2/
        ├── main.tf      # AMI data source, Security Group, EC2 instance
        ├── variables.tf # project_name, environment, instance_type, subnet_id, vpc_id, tags
        └── outputs.tf   # Exports: public_ip, instance_id, security_group_id
```

---

## ⚙️ Prerequisites

- [Terraform](https://developer.hashicorp.com/terraform/downloads) >= 1.0
- AWS CLI configured with valid credentials (`aws configure`)
- An AWS account with permissions to create VPC, EC2, and related resources

---

## 🚀 Getting Started

### 1. Clone the Repository

```bash
git clone https://github.com/iMohammedJameel/terraform-aws-lab.git
cd terraform-lab
```

### 2. Initialize Terraform

Downloads the AWS provider (`hashicorp/aws v6.49.0`) and initializes modules.

```bash
terraform init
```

### 3. Preview the Plan

```bash
terraform plan -var-file="dev.tfvars"
```

### 4. Apply the Configuration

```bash
terraform apply -var-file="dev.tfvars"
```

Type `yes` when prompted. Outputs on completion:

```
website_url  = "http://<ec2_public_ip>"
instance_id  = "i-xxxxxxxxxxxxxxxxx"
vpc_id       = "vpc-xxxxxxxxxxxxxxxxx"
```

### 5. Verify the Deployment

Open the `website_url` in your browser — you should see:

> **Hello from Terraform! 🚀**
> Project: my-lab | Environment: dev | Instance ID: i-xxx

---

## 🌍 Environments

| Variable | dev.tfvars | prod.tfvars |
|---|---|---|
| `environment` | `dev` | `prod` |
| `aws_region` | `us-east-1` | `us-east-1` |
| `vpc_cidr` | `10.0.0.0/16` | `172.40.0.0/16` |
| `subnet_cidr` | `10.0.1.0/24` | `172.40.1.0/24` |
| `instance_type` | `t3.micro` | `t3.small` |

Switch environments:

```bash
terraform apply -var-file="prod.tfvars"
```

---

## 🔧 Modifying & Redeploying

### Change the Instance Type

Edit `dev.tfvars`:

```hcl
instance_type = "t3.small"
```

Then re-apply. Terraform will **replace** the EC2 instance (due to `create_before_destroy`) while keeping the VPC and networking intact.

### Add a New Tag

```hcl
tags = {
  Project     = "my-lab"
  Environment = "dev"
  ManagedBy   = "Terraform"
  Owner       = "Mohammed"     # ← new tag
}
```

Re-apply — Terraform will **update** tags in-place without replacing any resource.

---

## 🏗️ Module Details

### VPC Module (`modules/vpc`)

Creates the full network layer using a `name_prefix` local (`{project_name}-{environment}`) and exports `vpc_id` and `subnet_id`.

| Variable | Description | Default |
|---|---|---|
| `project_name` | Prefix for all resource names | — |
| `environment` | Environment label (dev/prod) | — |
| `vpc_cidr` | CIDR block for the VPC | — |
| `subnet_cidr` | CIDR block for the public subnet | — |
| `tags` | Common tags merged with `Module = "vpc"` | `{}` |

**Outputs:** `vpc_id`, `subnet_id`

---

### EC2 Module (`modules/ec2`)

Uses a **data source** to fetch the latest `amzn2-ami-hvm-*-x86_64-gp2` AMI automatically, creates a Security Group, and launches an EC2 instance with Apache via `user_data`.

| Variable | Description | Default |
|---|---|---|
| `project_name` | Prefix for all resource names | — |
| `environment` | Environment label | — |
| `instance_type` | EC2 instance size | `t2.micro` |
| `subnet_id` | Injected from VPC module output | — |
| `vpc_id` | Injected from VPC module output | — |
| `tags` | Common tags merged with `Module = "ec2"` | `{}` |

**Outputs:** `public_ip`, `instance_id`, `security_group_id`

---

## 🗑️ Destroy All Resources

```bash
terraform destroy -var-file="dev.tfvars"
```

Confirm with `yes` — all 7 resources will be destroyed.

---

## 📸 Screenshots

### 🔐 AWS CLI Setup

**Configure credentials & verify identity**

![aws configure](Screenshots/Screenshot%202026-06-15%20145046.png)
![aws sts get-caller-identity](Screenshots/Screenshot%202026-06-15%20145107.png)

---

### 🏗️ Terraform Init & Plan

**`terraform init` — downloads AWS provider v6.49.0 and initializes modules**

![terraform init](Screenshots/Screenshot%202026-06-15%20145148.png)

**`terraform plan` — EC2 instance plan**

![plan ec2](Screenshots/Screenshot%202026-06-15%20145228.png)

**`terraform plan` — tags, user_data, Security Group details**

![plan sg egress](Screenshots/Screenshot%202026-06-15%20145245.png)
![plan sg ingress](Screenshots/Screenshot%202026-06-15%20145258.png)

**`terraform plan` — IGW, Route Table, Subnet, VPC**

![plan igw rt](Screenshots/Screenshot%202026-06-15%20154112.png)
![plan subnet vpc](Screenshots/Screenshot%202026-06-15%20154133.png)

---

### ✅ Terraform Apply

**Plan summary: 7 resources to add → `yes` → apply complete**

![terraform apply](Screenshots/Screenshot%202026-06-15%20154217.png)

**Apply outputs: `instance_id`, `vpc_id`, `website_url = http://98.81.197.201`**

![apply outputs](Screenshots/Screenshot%202026-06-15%20154231.png)

---

### ☁️ AWS Console Verification

**VPC — `my-lab-dev-vpc` Available**

![vpc console](Screenshots/Screenshot%202026-06-15%20154245.png)

**EC2 Instance — `my-lab-dev-web-server` Running on `t3.micro`**

![ec2 console](Screenshots/Screenshot%202026-06-15%20154310.png)

**Security Group — `my-lab-dev-sg`**

![sg console](Screenshots/Screenshot%202026-06-15%20154353.png)

**Internet Gateway — `my-lab-dev-igw` Attached**

![igw console](Screenshots/Screenshot%202026-06-15%20154403.png)

**Subnet — `my-lab-dev-public-subnet` Available**

![subnets console](Screenshots/Screenshot%202026-06-15%20154416.png)

**Route Table — `my-lab-dev-public-rt` associated with the public subnet**

![route tables console](Screenshots/Screenshot%202026-06-15%20154428.png)

---

### 🗑️ Terraform Destroy

**All 7 resources destroyed successfully**

![terraform destroy](Screenshots/Screenshot%202026-06-15%20154505.png)

---

## 🛠️ Tech Stack

- **Terraform** >= 1.0 · Provider `hashicorp/aws` v6.49.0
- **AWS** — VPC, EC2, Security Groups, IGW, Route Tables
- **Amazon Linux 2** — Apache (httpd) via user data

---

## 📄 License

This project was created as a hands-on lab for educational purposes as part of the **Digilians DevOps curriculum**.
