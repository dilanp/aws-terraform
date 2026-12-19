# Terraform remote backend setup on AWS (S3)
Remote backends allow teams to securely share and lock Terraform state files, a critical requirement for collaboration and consistency in DevOps workflows.

## File Structure

| File              | Purpose                                                                 |
|-------------------|-------------------------------------------------------------------------|
| `versions.tf`   | Specifies required Terraform version and AWS provider                  |
| `variables.tf`  | Declares input variables like `bucket_name`, `dynamodb_table`, etc.    |
| `s3bucket.tf`   | Creates the S3 bucket for remote backend            |
| `outputs.tf`    | Exposes outputs such as the bucket name and table name                 |

## Usage
Use the Terraform workflow to get the configuration deployed. Make sure you are in the `01-Terraform-Remote-Backend` working directory before running these commands.
```
# Initialize the project
terraform init

# Make sure your configuration is valid.
terraform validate

# Preview the resources to be created
terraform plan

# Apply the configuration
terraform apply

# Check the name/id of the S3 bucket created
aws s3 ls
```

## Sample backend configuration
Once the backend resources are created, use the following block in the main projects to store state remotely.
```
terraform {
  backend "s3" {
    bucket         = "your-tfstate-bucket-name"
    key            = "env-name/terraform.tfstate"
    region         = "us-east-1"
    dynamodb_table = "your-lock-table-name"
    encrypt        = true
  }
}
```