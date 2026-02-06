terraform {
  required_providers {
    local = {
      source  = "hashicorp/local"
      version = "2.5.2"
    }
  }
}

resource "local_file" "pet_files" {
  filename = var.pet_file_names[count.index]
  count = length(var.pet_file_names)
}

output "pet_files_output" {
  value = local_file.pet_files
}