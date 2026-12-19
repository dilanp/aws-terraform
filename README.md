# Setup the development environment
This project use AWS and other Terraform providers to manage multiple AWS resource types. You must follow the  instructions below to setup the local environment.

Download [Visual Studio Code](https://code.visualstudio.com/download) and install. Then install **`HashiCorp Terraform`** extension on Visual Studio Code.


## Install Terraform CLI

### Windows
Open a PowerShell session with administrator privileges and run the following commands. If you don't have the [Chocolatey](https://chocolatey.org/install) package manager installed then please install it first.
```
choco install terraform -y
terraform version
```

### Mac OS
```
brew tap hashicorp/tap
brew install hashicorp/tap/terraform
terraform version
```

## Install AWS CLI
 
### Windows
```
choco install awscli -y
aws --version
```
### Mac OS and Linux
Follow instructions on [AWS CLI](https://docs.aws.amazon.com/cli/latest/userguide/getting-started-install.html) page for Mac OS and Linux operating systems.

## Configure the AWS AIM user for CLI access.
Go to AWS Console -> IAM -> IAM Users. Create a new user with the following permissions.

<img src="images/aws-iam-user-permissions.png" alt="User permissions" style="width:500px;"/></br>

Then, under the **Security credentials** tab create a new **Access key** of `Command Line Interface (CLI)` use case.

<img src="images/aws-iam-user-access-key.png" alt="Access key" style="width:750px;"/></br>

You may use "terraform-cli" as your description tag value. Note down the following details generated and keep them safe for later.
- Access key
- Secret access key

Now you may run the following command to configure AWS CLI.
```
aws configure
```
Next, you will be prompt for parameters. Please enter the following  credentials. copied from AWS (IAM) console earlier.
- AWS Access Key ID:  **copied from AWS (IAM) console**
- AWS Secret Access Key:  **copied from AWS (IAM) console**
- Default region name: **us-east-1**
- Default output format: **json**
- Configure AWS skills and the AWS MCP server for your AI coding agent(s)?: **n**

After you are successfully logged in you may check your connectivity using the following command.
```
aws sts get-caller-identity
```

Now the environment is setup. You may continue with the exercises in the repository.