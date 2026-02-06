variable "pet_file_names" {
  type = list(string)
  default = [
    "dogs.txt", "cats.txt", "ducks.txt"
  ]
}

variable "pet_files_as_set" {
  type = set(string)
  default = [
    "dogs.txt", "cats.txt", "ducks.txt"
  ]
}