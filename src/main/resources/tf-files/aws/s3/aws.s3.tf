terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "5.81.0"
    }
  }
}

# creating an AWS bucket
resource "aws_s3_bucket" "inbound_messages_bucket" {
  bucket = "inbound_messages" # if bucket name is not provided, terraform use a random & unique name as the bucket name
  tags = {
    description = "Bucket for savings inboound objects"
  }
}

# adding objects to bucket
resource "aws_s3_bucket_object" "bucket_object" {
  bucket = aws_s3_bucket.inbound_messages_bucket.id
  key    = "some_file"
  source = "some_file.json"
}

# data block to read attributes of existing iam policy created for a group of users for which we want provide access
data "aws_iam_group" "existing_iam_policy" {
  group_name = "some_group_name_that_is_created_in_aws"
}

# create a bucket policy
resource "aws_s3_bucket_policy" "finance_users" {
  bucket = aws_s3_bucket.inbound_messages_bucket.id
  policy = <<EOF
  # policy code here
  EOF
}

