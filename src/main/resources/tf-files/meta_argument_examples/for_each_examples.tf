resource "local_file" "pet_files" {
  filename = each.value
  for_each = var.pet_files_as_set
}