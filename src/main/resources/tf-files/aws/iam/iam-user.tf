terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "5.81.0"
    }
  }
}
# this provider block helps in setting region, but this can be completely omitted by setting the region
# from command line or through environment variable. Also provider block can be added in a separate .tf file all together
provider "aws" {
  region = "eu-west-2"
}

# create iam users using aws_iam_user resource type provided by aws provider

resource "aws_iam_user" "sample-admin-user" {
  name = var.users[count.index]
  count = length(var.users)
}

# or use for-each

#  resource "aws_iam_user" "sample-admin-user" {
#    name = each.value
#    for_each = var.users
#  }

# create an iam policy
resource "aws_iam_policy" "admin_policy" {
  policy = file("admin_policy.json") # file method to read content from file
  description = "Admin User Policy"
}

# attach a policy to a user
resource "aws_iam_user_policy_attachment" "attach-policy" {
  policy_arn = aws_iam_policy.admin_policy.arn
  user       = aws_iam_user.sample-admin-user.name
}