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

## Resource Attributes

The output of a resource can be used as input for another resource. 

Output of a resource is one of its attributes and it can be called using the below sytax

_resource_type.resource_name.attribute_name_ 

e.g. ```${random_pet.pet_creator.id}```

Basic example of this can be found [here](/src/main/resources/tf-files/resource_attributes_examples)

## Resource Dependencies

When output of a resource is used as input for another resource, we would make use of reference expressions. E.g. ```${random_pet.pet_creator.id}```
When using reference expressions Terraform understands the dependency between the resources and creates the resources accordingly. 

In the example given [here](/src/main/resources/tf-files/resource_attributes_examples), first **random_pet** is created and then **local_file** resource is created. 
Terraform follows reverse order during destruction of resources 

Terraform allows us to specify dependencies explicitly. Syntax below 

```
depends_on = [
  resource_type1.resource_name,
  resource_type2.resournce_name
]
```

Example of explicit dependency can be found [here](src/main/resources/tf-files/resource_dependency_example/main.tf)

## Resource outputs 

Resource outputs can be saved in output block. Syntax below

```
output "name_of_the_output_variable" {
  value = reference_expression # (e.g. random_pet.pet_creator.id)
  description = "Describe the output variable here" # optional
}
```
Example of the output resource usage is [here](src/main/resources/tf-files/output_block_example/outputs_example.tf)

Created outputs can be seen using the command ```terraform output```

## More commands

- To show the current state: ```terraform show```
- Visual representation of the resources created by terraform and the resource dependencies: ```terraform graph```
- To validate & find errors(performs only a basic syntax and argument check) in the terraform config file: ```terraform validate```
- To format the configuration file: ```terraform fmt```
- To check the list of providers: ```terraform providers```

## Life Cycle Rules 

Terraform Life cycle rules helps us with immutability. Examples below 
- Avoid destroying a resource when terraform apply command is used when the resource is modified)
- Creating the resource before deleting the old version of it(by default Terraform destroys first before creating the resource but we can change the behaviour using Life cycle rules)
- Ignore changes of few attributes

Example of life cycle block for creating a resource before destroy is below 

```
 resource "local_file" "names" {
    filename = "test.txt"
    content = "Hello there!"
    lifecycle {
      create_before_destroy = true
    }
}
```

Example of life cycle block for preventing a resource to be destroyed

```
 resource "local_file" "names" {
    filename = "test.txt"
    content = "Hello there!"
    lifecycle {
      prevent_destroy = true
    }
}
```

Example of life cycle block for ignoring changes to a specific attribute

```
 resource "local_file" "names" {
    filename = "test.txt"
    content = "Hello there!"
    tags = {
      Name = "testing" 
    }
    lifecycle {
      ingore_changes = [
      tags
      ]
    }
}
```

## Data Sources

Terraform has the ability to read the attributes of existing resource that was created by another IaS code tool or even manually created resources

 THe **data** block helps us with the same(syntax is very similar to resource block). Refer the code in the [data_sources_example](src/main/resources/tf-files/data_sources_example) directory for sample code. 
 
To understand what attributes are exposed by a resource_type we need to refer the provider documentation 

## Meta Arguments

We have already seen few meta arguments in the earlier topics i.e lifecycle and depends_on

We have few more, lets look at few of them 

- count: allows us to create multiple resources based on the count provided. [Click here for example code for count meta argument is here](/src/main/resources/tf-files/meta_argument_examples/count_argument_example.tf). Syntax for count is meta argument is below

Example for creating 3 local file resources(However it doesn't create 3 actual files as the file name is same, so it ends up creating and replacing the same file. Refer the example above for avoiding this issue)
In the example in the  above link, if the positions of the elements in filename variable(which is a list variables) is changed, then terraform would have to destroy and create the resources at each index
```
resource "local_file" "test_file" {
  filename = "test1.txt" 
  content = "some content"
  count = 3
}
```

- for-each: For each is a better way of creating multiple resources compared to count meta argument. [Click here for example code for for-each meta argument is here](/src/main/resources/tf-files/meta_argument_examples/for_each_examples.tf). Syntax for for-each is meta argument is below

```
resource {
  filename = each.value
  content = "some content"
  for-each(var.file_names)
}
```

# Provider Version Constraints 

To control the provider plug-in versions the blocks similar to the below should be used. 
Example block for local_file provider plugin

```
terraform {
  required_providers {
    local_file {
      source = 'hashicorp/local
      version = "1.4.0"
    }
  }
}
```

There are various ways to mention the provider versions 

- **=** operator: gets the exact version mentioned
- **!=** operator: avoids the version mentioned so it looks for lower versions 
- **>** operator: gets versions greater than the one mentioned
- **<** operator: gets versions lower than the one mentioned
- **< > !=**(e.g version < 2.0.0 > 1.2.0 != 1.4.0): Gets the version between 2.0.0 & 1.2.0 but avoids 1.4.0
- **~>**(e.g. ~>x1.2): gets the maximum version that matches the pattern. In this example 1.9 if available

## Working with AWS 

### IAM 

To create IAM policies, users and attaching a policy to a user, please refer this [configuration ](src/main/resources/tf-files/aws/iam/iam-user.tf)

To create buckets

## Terraform state from backend

Terraform state must be managed at the shared location instead of local machines as this provides state locking 
which can prevent corruption of state file(when multiple people tries to change the state file).

```
terraform {
  backend "s3" {
    key = "terraform.tfstate"
    region = "us-east-1"
    bucket = "remote-state"
  }
}
```

### Terraform state commands

Terraform provides list of commands that allow us to list, pull and manipulate state. These commands must be used instead of
manually editing the state file

- **list command:** ```terraform state list``` command lists all the resources that are recorded within the state file. The output of the command would be list of resource addresses and no other details. You can also add additional argument to this command to list the matching resource
- **show command with resource address as argument:** ```terraform state show <resource_address>``` (resource address is combination of resource_type and name. e.g. local_file.pets). To display all the detailed attributes and current state data of a single, specific resource as recorded in your Terraform state file
- **move command** - to move items from a terraform state file. Syntax: ```terraform state mv <OPTIONS> <SOURCE> <DESTINATION>```. 
  - One use case would be: renaming a resource without destroying & recreating it.
  - Another use case: moving an item from one state file to another state file present in another configuration directory
- **To view the contents of the remote state**: ```terraform state pull```. The output of the command then be passed to JSON query tools like JQ for filtering purposes. 
  - Example of JQ - ```terraform state pull | jq '.resources[] | select(.name == "<name of the resource>")'```
- **remove command** - ```terraform state rm <RESOURCE_ADDRESS>``` To remove items from the state file. This command is used when you no longer wish to manage the resource using terraform. Please note that this command 
does not remove the actual infrastructure, it is only removed from terraform management. Once the command is executed, ensure to remove the corresponding resource block(s) from configuration file.

## AWS EC2

To create EC2 instance, SSH key pair(used to connect to the instance) and for creating a static IP for the EC2, please refer this [configuration ](src/main/resources/tf-files/aws/ec2/ec2.tf)

### EC2 resource

EC2 resource requires 2 mandatory arguments 
- AMI - the type of EC2 resource you would like to create(e.g. windows/linux)
- instance type - a specific hardware configuration of a virtual server

To connect to the EC2 resource(if it is a linux server) we would need the following arguments
- key_name - existing private key 
- user_data - existing public key

Please note that if user_data is added later(after the EC2 instance is created and terraform configuration is changed)
then terraform won't destroy and re-create the EC2 instance. Instead, it will modify the existing instance. 

## Provisioners

Providers are used to execute commands when creating the resources. Providers go inside the resource block. 
Example of a "local_exec" provider block below

```
resource "aws_eip" "eip" {
  vpc = true
  instance = aws_instance.cerberus.id
  provisioner "local-exec" {
    command = "echo ${aws_eip.eip.public_dns} >> /root/cerberus_public_dns.txt"
  }
}
```

By default, provisioner blocks are executed when the resources are created. We can change the behaviour by introducing when argument. Example below
```
provisioner "local-exec" {
    when = "destroy"
    command = "echo ${aws_eip.eip.public_dns} >> /root/cerberus_public_dns.txt"
 }
```

It is recommended to use native options provided by the resource type rather than using provisioners(e.g. user_data attribute provided by aws_instance resource)

## Tainting

In Terraform, tainting is the process of marking a specific resource as "degraded" or "damaged" in the state file to force its destruction and recreation during the next execution

- Command to taint a resource ```terraform taint <RESOURCE_ADDRESS>```
- Command to untaint a resource ```terraform untaint <RESOURCE_ADDRESS```
- Automatic Tainting: Terraform may automatically taint a resource if a multi-step "create" action fails (like a failed local-exec/remote-exec provisioner), indicating that the resource might not be fully functional.

### Modern Alternative (Deprecated Command)
The terraform taint command is now deprecated (as of v0.15.2+). HashiCorp now recommends using the -replace option with terraform apply or terraform plan instead.

- Preferred Syntax: ```terraform apply -replace="aws_instance.example"```
- Why it's better: It avoids creating an interim "tainted" state that could accidentally be triggered by another teammate. The replacement happens immediately as part of the specific plan you are running.

## Debugging in Terraform

To debug Terraform, we can make use of logs created by Terraform during execution. By default, Terraform may not display enough logs 
for us to do better debugging so we need to enable additional logging(with LOG level as TRACE which is the most verbose log level). To do this we can set the log-level using command ```export TF_LOG=TRACE```

Once the log level is set, the terraform commands would print more information on the console while they are being executed. 

We can also save the logs in a file by setting the following environment variable ```export TF_LOG_PATH=/path/to/log.log```

## Terraform import

To manage the existing resources that were not created by Terraform, we can make use of Terraform import functionality 

### Steps to import an existing resource

1. Run the import command ```terraform import <resource_type>.<resource_name> <unique_attribute>```
2. But when we use the above command, Terraform gives an error saying this resource configuration doesn't exist. So we must create an empty resource block in the 
configuration file which will allow us to successfully run the above command. 
3. Once the command is successfully finished running, the terraform state file would be updated with the resource details which then can be copied back to the
main configuration file

## Terraform functions

We have seen below examples of functions earlier but there are more. Let's learn about them. 

- file : to read contents of a file
- length : to find the length of a 
- toset: to convert a list to set
 

### Integer functions: 
- max, min: to find a maximum or minium number in a list. Example: ```max(var.values...)```
- ciel, floor: to round a number to the closest upper or lower value. Example: ```ciel(10.1)``` results 11 and ```floor(10.1``` results 10

### String functions: 
- split: to split a string with a seperator. Example: ```split(",", "abc,def,ghi")``` results a list output
- lower, upper: to convert a string to lower and upper cases
- title: to convert a string to title casing(first letter is upper and the remaining are lower)
- substr: To extract a sub string from another string. Example: ```substr(var.ami, 0, 7)```
- join: converts a list to string by joining all the elements with a delimeter

## Collection functions

Consider the below variables as examples on which we would be using the functions

```
variable "ami" {
  type = list
  default = ["AMI-abc", "AMI-123", "AMI-xyz"]
}
```

```
variable "ami-region-map" {
  type = map
  default = {
    "us-east-1" = "AMI-abc",
    "eu-west-2" = "AMI-123",
    "ca-central-1" = "AMI-xyz"
  }
}
```

- length: to find the length of a list
- index: to find an index of a specific element of a list. Example: ```index(var.ami, "AMI-123")```
- element: to find an element located a specific index. Example: ```element(var.ami, 2)```
- contains: to check if an element is present in a list. Example: ```contains(var.ami, "AMI-123")```
- keys: to convert the keys of a map into a list. Example: ```keys(var.ami-region-map)```
- values: to convert the values of a map into a list. Example: ```values(var.ami-region-map)```
- lookup: to find the value of a key in a map. Example: ```lookup(var.ami-region-map, "eu-west-2")```. Results an error if the keys is missing. To avoid an error we can send a default value as third argument like this ```lookup(var.ami-region-map, "eu-west-2", "AMI-123)```

All the Terraform functions can be executed/tested with the help of terraform console. To enable it, use the command ```terraform console```

## Terraform workspace

Terraform Workspaces allow you to use the exact same configuration code to manage multiple distinct sets of infrastructure. Each workspace has its own independent state file.

The Analogy: Think of Workspaces like Git Branches. The code is the same, but the "context" is different. You can switch between branches (workspaces) to work on different versions of the infrastructure without them interfering with each other.

The Example: "Dev" vs. "Prod" S3 Buckets

Let's say you want to deploy an AWS S3 bucket. You need one for Development and one for Production, but you don't want to copy-paste your code into two different folders.

1. The Terraform Code (main.tf)

To make this work, we use the special variable ${terraform.workspace} inside our code. This variable automatically fills in the name of the workspace you are currently in.

```
provider "aws" {
  region = "us-east-1"
}

resource "aws_s3_bucket" "app_bucket" {
  # We use the workspace name to ensure the bucket name is unique
  bucket = "my-app-storage-${terraform.workspace}"

  tags = {
    Environment = terraform.workspace
  }
}
```

2. The Workflow

Step A: Initialize and see current status First, run terraform init. Then, check your workspace:

```terraform workspace show``` - returns the name of the current workspace
default

Step B: Create and Deploy the "Dev" environment We create a new workspace called dev and switch to it.

```terraform workspace new dev``` - creates a new workspace called **dev**

Now, we run terraform apply. Because ${terraform.workspace} resolves to dev, Terraform creates a bucket named my-app-storage-dev.

Step C: Create and Deploy the "Prod" environment Now, we want to deploy the production infrastructure. We create a new workspace called prod.

```terraform workspace new prod```

Crucially, when you switch to a new workspace, Terraform sees an empty state. It does not know about the "dev" resources. When you run terraform apply here, it creates a new bucket named my-app-storage-prod.

What just happened to the State Files?

Terraform manages this by creating a hidden directory structure. It separates the state files so they never overwrite each other:

- Default Workspace: Uses ./terraform.tfstate
- Dev Workspace: Uses ./terraform.tfstate.d/dev/terraform.tfstate
- Prod Workspace: Uses ./terraform.tfstate.d/prod/terraform.tfstate

### Terraform workspace commands

- terraform workspace list - displays the list of available workspaces
- terraform workspace new <name-of-the-workspace> - creates a new workspace
- terraform workspace select <name> - switches to the given workspace
- terraform workspace show: displays the current workspace name 
- terraform workspace delete <name> - deletes workspace

When working with workspaces Terraform creates a directory(terraform.state.d) for saving state files for all workspaces. 