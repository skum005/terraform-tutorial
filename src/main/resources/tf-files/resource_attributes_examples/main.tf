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

resource "local_file" "pets_file" {
  filename = var.file_name
  content = "My pet is ${random_pet.pet_creator.id}"
}

resource "random_pet" "pet_creator" {
  prefix = var.pet_prefix
  separator = " "
  length = var.pet_word_count
}