# AWS EKS Cluster with Terraform
Let's provisions a production-ready Amazon EKS cluster using Terraform. We build this step-by-step, covering IAM roles, networking, node groups, and outputs.

## AWS EKS Cluster Architecture

<img src="../images/aws_eks_cluster_architecture.png" alt="AWS EKS Cluster Architecture" style="width:900px;"/></br>

## EKS Terraform manifest structure

| File | Description |
|------|-------------|
| `versions.tf` | Required Terraform + AWS provider versions |
| `variables.tf` | Input variables (region, cluster name, etc.) |
| `remote_vpc_state.tf` | Remote backend for Terraform state (S3 + DynamoDB) |
| `locals.tf` | AWS data sources and local values |
| `eks_tags.tf` | Common tags for resources |
| `eks_cluster_iam_role.tf` | IAM role for EKS control plane |
| `eks_cluster.tf` | EKS cluster resource definition |
| `eks_nodegroup_iam_role.tf` | IAM role for EKS worker node groups |
| `eks_nodegroup.tf` | Private node group configuration |
| `eks_outputs.tf` | Useful Terraform outputs (kubeconfig, cluster details) |

## Deploy AWS VPC infrastructure
```
# Change Directroy
cd .\04-EKS\vpc\ 

# Terraform Initialize
terraform init

# Terraform Validate
terraform validate

# Terraform Plan
terraform plan -out tfplan.plan

# Terraform Apply
terraform apply -auto-approve tfplan.plan
```
Ensure your VPC infrastructure is deployed correctly on AWS console.

<img src="../images/aws-console-vpc-resources.png" alt="AWS Console VPC Resources" style="width:1000px;"/></br>

## Deploy AWS EKS infrastructure
```
# Change Directroy
cd ..\eks\

# Terraform Initialize
terraform init

# Terraform Validate
terraform validate

# Terraform Plan
terraform plan -out tfplan.plan

# Terraform Apply
terraform apply -auto-approve tfplan.plan
```
Note down the EKS kubeconfig command output `to_configure_kubectl`.

<img src="../images/aws-eks-kubeconfig.png" alt="AWS EKS Kubeconfig Command" style="width:800px;"/></br>

## Configure kubectl CLI to access EKS cluster
```
# EKS kubeconfig
aws eks --region <aws_region> update-kubeconfig --name <cluster_name>
aws eks --region us-east-1 update-kubeconfig --name retail-dev-eksdemo1

# List Kubernetes Nodes
kubectl get nodes

# List Kubernetes Namespaces
kubectl get namespaces

# List Kubernetes Pods 
kubectl get pods -n kube-system
```

If you want to view Cluster resources on AWS Console you might have to grant your root user (arn:aws:iam::[ACCOUNT_NUMBER]:root) or login user with `AmazonEKSClusterAdminViewPolicy` and/or `AmazonEKSClusterAdminPolicy` acces policy.

## Browse EKS cluster features on AWS Console
First login to your AWS Console -> EKS
- Review Tabs
- Overview
- Resources
- Compute
- Networking
- Add-ons
- Access
- Observability
- Update history
- Tags

