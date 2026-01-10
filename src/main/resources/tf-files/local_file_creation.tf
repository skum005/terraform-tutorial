resource "local_file" "pets" {
  filename = "pets.txt"
  content = "Hi there, this is my first resournce created by teraform"
}