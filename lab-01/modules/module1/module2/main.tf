resource "local_file" "module2_file" {
  filename = "${path.module}/module2_file.txt"
  content  = "This is sample for module2"
}


