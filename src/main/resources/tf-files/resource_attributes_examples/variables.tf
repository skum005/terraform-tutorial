variable "file_name" {
  type = string
  description = "Name of the file along with path"
  default = "output/pets_file_output.txt"
}

variable "pet_prefix" {
  type = string
  description = "Prefix of the pet you want to create"
  default = "Mrs."
}

variable "pet_word_count" {
    type = number
    default = 2
}