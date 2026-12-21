# Conversion of VPC Terraform resources to a reusable Module

## Benefits of modularization
- Reusability: Same VPC module can be used across environments (dev, test, prod).
- Isolation: VPC logic is isolated from the rest of the infrastructure.
- Consistency: Centralized config leads to fewer errors and better collaboration.
- Scalability: Easy to extend module with more resources or logic.

## Code structure
```
03-VPC-Module/
├── modules/
│   └── vpc/
│       ├── data_locals.tf
│       ├── main.tf
│       ├── outputs.tf
│       ├── variables.tf
│       └── README.md
├── versions.tf
├── variables.tf
├── vpc.tf
├── outputs.tf
├── terraform.tfvars
└── README.md
```

## Module files breakdown
| File                             | Purpose |
|----------------------------------|---------|
| `modules/vpc/main.tf`            | Core VPC resource definitions |
| `modules/vpc/variables.tf`       | Inputs required by the VPC module |
| `modules/vpc/outputs.tf`         | Outputs exported by the module |
| `modules/vpc/data_locals.tf`     | Contains `data` blocks and `locals` |
| `modules/vpc/README.md`          | (Optional) Add usage documentation for the module |

## Deployment
```
# Change Directroy 
cd .\03-VPC-Module\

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
