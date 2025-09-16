# Terraform AWS S3 + IAM Project

## Overview
This Terraform project provisions AWS resources:

- **S3 Bucket** → Stores raw or processed data.  
- **IAM User & Policy** → Provides secure access to the S3 bucket.  

All resources are managed as **Infrastructure as Code (IaC)** using Terraform.

---

## Folder Structure

```
terraform-project/
├── main.tf            # S3 bucket and IAM user resources
├── variables.tf       # Input variables
├── outputs.tf         # Outputs
└── terraform.tfvars   # Variable values for environment
```

---

## Prerequisites

- Terraform >= 1.3.0  
- AWS CLI installed and configured with credentials  

---

## Setup

1. **Clone the repository**
```bash
git clone https://github.com/your-username/terraform-project.git
cd terraform-project
```

2. **Configure AWS credentials**
```bash
aws configure
# Enter AWS Access Key ID, Secret Access Key, and default region
```

3. **Set variables**
Edit `terraform.tfvars`:
```hcl
aws_region  = "ap-south-1"
bucket_name = "my-terraform-bucket-12345"
environment = "dev"
```

---

## Terraform Commands

1. **Initialize Terraform**
```bash
terraform init
```

2. **Preview changes**
```bash
terraform plan -var-file=terraform.tfvars
```

3. **Apply changes**
```bash
terraform apply -var-file=terraform.tfvars
```

4. **Destroy resources**
```bash
terraform destroy -var-file=terraform.tfvars
```

---

## Outputs

- **S3 Bucket Name** → `bucket_name`  
- **IAM User Name** → `iam_user`  
- **IAM Access Key & Secret** → `iam_access_key`, `iam_secret_key` (sensitive)

---

## Notes

- Terraform is the **source of truth**; manual changes in AWS Console may be overridden.  
- Use `terraform plan` to review changes before applying.  
- Can be extended to include Lambda, Databricks, or other AWS services.  

---

## References

- [Terraform AWS Provider Documentation](https://registry.terraform.io/providers/hashicorp/aws/latest/docs)  
- [Terraform Best Practices](https://www.terraform.io/docs/language/index.html)
