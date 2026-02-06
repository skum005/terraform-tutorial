resource "local_file" "names" {

  filename = "test_names.txt"
  content = data.local_file.data_load.content

}
// exposes "content" attribute
data "local_file" "data_load" {
  file = "input_file.txt"
}