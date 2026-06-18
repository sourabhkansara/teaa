module "sub_module2" {
  source = "./module2"

}


resource "local_file" "module1_file" {
  filename = "${path.module}/module1_file.txt"
  content  = "This is sample for module1"
}


