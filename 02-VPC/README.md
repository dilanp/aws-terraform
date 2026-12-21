# Deploy AWS VPC (Virtual Private Cloud) infrastructure with Terraform

## AWS VPC architecture

<img src="../images/aws-vpc-architecture.png" alt="AWS VPC Architecture" style="width:800px;"/></br>

## AWS VPC - public and private subnet routes

<img src="../images/vpc-public-private-routes.png" alt="AWS VPC Architecture" style="width:800px;"/></br>

## Deploy infrastructure
First make sure that the remote backend is correctly configured in the `versions.tf` file.
```
terraform {
  required_version = ">= 1.0.0"
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = ">= 6.0"
    }
  }
# Remote Backend
  backend "s3" {
    bucket       = "tfstate-dev-us-east-1-537bj9"
    key          = "vpc/dev/terraform.tfstate"
    region       = "us-east-1"
    encrypt      = true
    use_lockfile = true
  }
}
```

Then, run the Terraform workflow to deploy the VPC infrastructure.
```
# Change Directroy 
cd .\02-VPC\

# Terraform Initialize
terraform init

# Terraform Validate
terraform validate

# Terraform Plan
terraform plan -out tfplan.plan

# Terraform Apply
terraform apply -auto-approve tfplan.plan

```
You may view the created VPC infrastructure on AWS console.

<img src="../images/aws-console-vpc-resources.png" alt="AWS Console VPC Resources" style="width:900px;"/></br>

If you want to save costs, you may consider destroying infrastructure using Terraform.
```
terraform destroy -auto-approve
```

## Terraform variable precedence

<img src="../images/terraform-variable-precedence.png" alt="Terraform Variable Precedence" style="width:800px;"/></br>

### 1 - Default Values from variables
```
variable "environment" {
  description = "Deployment environment (e.g., dev, staging, prod)"
  type        = string
  default     = "dev"
}

# Terraform Plan
terraform plan
```

### 2 - Environment variables
```
# Set environment variables (prefex: TF_VAR_)
export TF_VAR_environment="dev"
export TF_VAR_aws_region="us-east-2"

# Verify if env variable is set
echo $TF_VAR_environment_name, $TF_VAR_aws_region
env | grep TF_

# Terraform Plan
terraform plan
```

### 3 - Use terraform.tfvars file
An example TFVARS file.
```
# Environment & Region 
environment_name = "dev1"
aws_region       = "us-east-1"

# CIDR for VPC
vpc_cidr = "10.1.0.0/16"

# Subnet mask (/24 subnets)
subnet_newbits = 8
```
- The exact file name `terraform.tfvars` must be used.
- It must exist in the same directory where your Terraform manifests exist.
Run terraform commands to review the plan output.
```
# Terraform Plan
terraform plan
```

### 4 - Use *.auto.tfvars file
- Files: `*.auto.tfvars` and `*.auto.tfvars.json` files.
- Automatically loaded by Terraform (no -var-file flag needed).
- If multiple .auto.tfvars exist, they are loaded in alphabetical order.
- Format is as same as in terraform.tfvars file.

### 5 - Use -var-file argument
Can be placed anywhere. But, you must use the `-var-file` flag. Overrides variable values defined in all above 4 configuration methods.
```
# Terraform Plan with prod environment variables
terraform plan -var-file=prod.tfvars
```
