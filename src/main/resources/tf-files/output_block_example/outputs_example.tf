terraform {
  required_providers {
    local = {
      source  = "hashicorp/local"
      version = "2.5.2"
    }
    random = {
      source  = "hashicorp/random"
      version = "3.6.3"
    }
  }
}

resource "local_file" "output_block_example" {
  filename = "/output_block_example_file.txt"
  content = random_pet.some_pet.id
}

resource "random_pet" "some_pet" {
  prefix = "Mrs."
  length = 2
  separator = " "
}

output "file_content" {
  value = local_file.output_block_example.content
}
