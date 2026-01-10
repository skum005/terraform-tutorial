# Teraform Tutorial

## What is Teraform

Terraform is an open-source infrastructure as code (IaC) software tool created by HashiCorp. 
It allows users to define and provision a datacenter infrastructure using a high-level configuration language known as HashiCorp Configuration Language (HCL), or optionally JSON.

Before learning Teraform, lets try to understand Infrastructure as Code(IaC)

### What is Infrastructure as Code (IaC)?

Imagine you want to set up a server, a database, and a network for your application. 
Traditionally, you would log into a cloud provider's console (like AWS, Azure, or GCP) and manually click through various menus to create each resource. 
This process is time-consuming, error-prone, and difficult to reproduce.

IaC solves these problems by allowing you to define your infrastructure in code. 
Instead of manual clicks, you write configuration files that describe the desired state of your infrastructure. 
This code can then be version-controlled, shared, and automatically deployed.

### Benefits of IaC:

- Consistency: Ensures that your infrastructure is always provisioned in the same way, avoiding configuration drift.
- Reproducibility: Easily recreate your entire infrastructure in different environments (development, staging, production).
- Speed: Automates the provisioning process, reducing deployment times.
- Version Control: Track changes to your infrastructure code, making it easy to revert to previous versions.
- Collaboration: Teams can collaborate on infrastructure definitions using familiar development workflows.

### Why Terraform?

Terraform stands out among other IaC tools for several reasons:

- Cloud-Agnostic: It supports a wide range of cloud providers (AWS, Azure, GCP, DigitalOcean, etc.) and on-premise solutions. This means you can use a single tool to manage infrastructure across different environments.
- Declarative: You describe the desired state of your infrastructure, and Terraform figures out how to get there. You don't need to specify the step-by-step process.
- State Management: Terraform keeps a "state file" that records the real-world state of your infrastructure. This allows it to detect changes, plan updates, and prevent accidental deletions.
- Modularity: You can organize your Terraform code into reusable modules, promoting best practices and reducing code duplication.

## Installation

First, you need to install Terraform on your local machine.

1. Download Terraform: Visit the official Terraform website: https://www.terraform.io/downloads
2. Choose your operating system: Download the appropriate package (e.g., macOS, Windows, Linux).
3. Unzip the package: Extract the downloaded archive. You'll find a single executable file named terraform.
4. Add to PATH (recommended): For convenience, add the directory containing the terraform executable to your system's PATH. This allows you to run terraform commands from any directory in your terminal.
- Windows: Search for "Environment Variables," click "Environment Variables," select "Path" under "System variables," click "Edit," and add the path to the directory where you unzipped Terraform.
- macOS/Linux: You can move the terraform executable to /usr/local/bin (which is usually in your PATH) or add its directory to your shell's configuration file (e.g., ~/.bash_profile, ~/.zshrc).
5. Verify installation: Open your terminal or command prompt and type: ```teraform -v```. You should see the Terraform version printed, confirming a successful installation.

## HashiCorp Configuration Language(HCL)

Hashicorp Configuration Language(HCL) is used in Teraform to create infrastructure.

Teraform syntax for creating a resource has the below elements

- resource block
- provider
- resource type
- resource name(custom)
- arguments(depends on the provider and resource type)

Please refer the image below for the syntax

![teraform-syntax](src/main/resources/images/teraform-syntax.jpg)

Simple example of Terraform file that creates a local file can be found [here](src/main/resources/tf-files/local_file_creation.tf)

### Execution

#### Create

Before executing the terraform commands that creates the resource, lets understand the below commands.

1. **teraform init**: This is always the first command you run. It prepares your working directory for use with Terraform.
- What it does: It downloads the necessary provider plugins (like AWS, Azure, or Google Cloud) defined in your code. It also initializes the backend, which is where Terraform stores the state file (the record of what it has built).
- When to use it: When you create a new configuration, clone a repository, or change your backend settings.
2. **terraform plan**: This is a "dry run" or a preview stage.
- What it does: It compares your code against the current state of your infrastructure. It then lists exactly what it intends to do: Add, Change, or Destroy.
- Why it's important: It allows you to catch mistakes before they cost money or break your production environment. It does not actually change your infrastructure.
3. **teraform apply**: This is the execution phase where the "magic" happens.
- What it does: It carries out the actions proposed in the plan. It reaches out to the cloud provider's API to create or modify resources.
- The Safety Net: By default, it will show you the plan again and ask for a manual yes confirmation before proceeding. Once finished, it updates the terraform.tfstate file.
4. **terraform show**: This is your inspection tool.
- What it does: It provides a human-readable output of your current state file or a plan file.
- Use case: If you want to see the exact IP addresses, IDs, and attributes of the resources Terraform has already deployed without logging into your cloud console.

To execute the Teraform code that was created, follow below steps. 

```terraform init```
```terraform plan```
```terraform apply```

#### Update

After updating the tf file with new configuration you can use the same ```terraform apply``` command to update the resources

During the update, terraform outputs the exact changes it is going to make. Let's update the file permissions for the resource we created earlier 
and look at how terraform shows the output for ```terraform plan``` command. Refer the below screenshot

![update-resource](/src/main/resources/images/terraform-update.jpg)

#### destroy 

To delete the created resource, you can use ```terraform destroy``` command


## Providers

When terraform init command is executed the plug-ins(e.g. plugs for aws, gcp, azure, local etc..) for all required providers would be installed. 
Terraform uses plug-in based architecture to work with hundreds of such infrastructure platforms(aws, gcp, azure etc.). Terraform
providers are distributed by Hashicorp and available at terraform _registry registry.terraform.io_ 

Three tiers of providers 

- Official - created & owned by Hashicorp
- Partner - created by partner organizations(e.g. heroku, digitalocean)
- Community - created & published by individual contributors(e.g. activedirectory, ucloud)

plug-in are downloaded into .terraform directory that gets created under the working directory

plug-in name format has Organizational Namespace(e.g. hashicorp in the plugin hashicorp/local) and type of provider(local in this case) 

## Configuration directory

- The directory where terraform files are created
- The configuration directory
  - can have multiple config(.tf) files
  - can have a single file with multiple resource configurations in it(usually names main)
- There are other configuration files that can be created under this configuration directory such as
  - variables.tf - contains variable declarations
  - outputs.tf - contains outputs from resources
  - provider.tf - contains provider definition
  - main.tf - main configuration file containing resource definitions

## Terraform Variables

Variables can be used in the resource blocks for assigning values to the arguments 
instead of hard-coding the values. Variables are created usually inside variables.tf file

Syntax and example of a variable block: 

### Syntax
```
variable "name-of-the-variable" {
  argument_1 = "value 1"
  argument_2 = "value 2"
}
```

### example 

variable "content" {
  default = "This is the content of the file"
}

### Calling of variable inside resource block

```
resource "local_file" "pets" {
  filename = "/root/test"
  content = var.content
}
```

### Deep dive variables 

- There are three arguments for variables block _default, type and description_
  - type & description are optional 
- Simple variable types that can be used are _string, number, bool_. If not type is assigned the default value would be "any"
- Terraform also supports advanced variable types such as list, map, object, tuple

#### Example of a variable block with all arguments
```
variable "filename" {
  default = "test_file.txt"
  description = "Name of the file that needs to be created"
  type = string
}
```

#### List example 
```
variable "titles" {
  type = list(string)
  default = ["Mr.", "Mrs.", "Miss"]
  description = "Titles of a person"
}
```

#### Set example
Set is very similar to list except it doesn't accept duplicates
```
variable "weekends" {
  type = set(string)
  default = ["FRI", "SAT", "SUN"]
  description = "Weekend short names"
}
```
#### Tuple example
Tuple is also similar to lists but it can accept multiple data types within a single variable. 
Ensure that the elements order follow the order of types while defining to avoid errors. 
```
variable "person_attributes" {
  type = tuple([string, number, bool])
  default = ["Santosh", 38, true]
  description = "Person Name, Age and isAdult attributes"
 }
```
#### Map example
Map variable holds key value pairs
```
variable "file_attributes_map" {
  type = map
  default = {
    "filename" = "test.txt"
    "content" = "Default test content"
  }
}
```

#### Object example
An object requires a schema that defines the name and type of each internal attribute.
- Structured Data: Best for representing a single "thing" with multiple properties.
- Strict Schema: Terraform will throw an error if you pass a value that is missing a required attribute or has the wrong data type.
- Accessing Values: You access object attributes using dot notation: var.user_profile.name.
```
variable "user_profile" {
  description = "A complex object representing a user"
  type = object({
    name       = string
    age        = number
    is_active  = bool
    tags       = list(string)
  })

  default = {
    name      = "John Doe"
    age       = 30
    is_active = true
    tags      = ["engineering", "remote"]
  }
}
```

## Variable definition, assignment and precedence 

The variables that are declared can be either defined in the variable definition files. Below are the different ways to definite them
  -  terraform.tfvars: Use this for values that apply to your current working directory by default. Since it loads automatically, it’s great for local development settings.
  - *.auto.tfvars: Use these when you want to organize a large number of variables into separate files without having to manually specify them in the command line. Terraform loads all files ending in .auto.tfvars alphabetically.
  - Custom .tfvars (e.g., prod.tfvars): Use these to manage multiple environments. Because they are not auto-loaded, you must explicitly tell Terraform which one to use. This prevents accidental deployments to the wrong environment. Command: ```terraform apply -var-file="prod.tfvars"```

If a variable is defined in multiple places, Terraform follows a strict "last one wins" hierarchy:

1. CLI Arguments: -var or -var-file (Highest priority)
2. *.auto.tfvars (Alphabetical order)
3. terraform.tfvars.json
4. terraform.tfvars 
5. Environment Variables: TF_VAR_<name>
6. Variable Defaults: Defined in the variable block (Lowest priority)

## Terraform Variable Files (`.tfvars`)

### Supported Variable File Types

| Extension        | File Name Example        | Behavior        | Best Use Case |
|------------------|--------------------------|-----------------|---------------|
| `.tfvars`        | `terraform.tfvars`       | **Auto-loaded** | Storing project-wide default values. |
| `.tfvars`        | `dev.tfvars`             | **Manual load** | Environment-specific values (e.g., `dev`, `prod`). |
| `.auto.tfvars`   | `network.auto.tfvars`    | **Auto-loaded** | Organizing variables into logical groups. |
| `.json`          | `params.tfvars.json`     | **Auto / Manual** | When values are generated by external scripts. |

---

### Using Variable Files with Terraform CLI

#### Auto-loaded files
Terraform automatically loads:
- `terraform.tfvars`
- `*.auto.tfvars`
- `*.auto.tfvars.json`

No additional flags are required:

```bash
terraform plan
terraform apply
```

#### Manually loading variable files
Use the -var-file flag for environment-specific or custom files:
```
terraform plan -var-file="dev.tfvars"
terraform apply -var-file="prod.tfvars"
```
You can load multiple files:
```
terraform apply \
  -var-file="network.tfvars" \
  -var-file="security.tfvars"
```

#### Recommended Best Practices
- Use terraform.tfvars for shared defaults
- Use *.auto.tfvars to logically group variables (networking, IAM, etc.)
- Use env.tfvars (dev.tfvars, prod.tfvars) for environment isolation
- Avoid committing sensitive values — use environment variables or a secrets manager