resource "local_file" "dogs" {
  filename = "/dogs.txt"
  content = "I love dogs more than cats"
  file_permission = "0700"
}