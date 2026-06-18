locals {
  prefix = "dev"
  foo    = "foo-${var.first_file}"
}


resource "local_file" "sample_file" {
  filename = "${path.module}/${local.prefix}-${var.first_file}"
  content  = "Hello  good afternoon My name is Sourabh Kansara"
}

resource "local_file" "Demo_file" {
  filename = "${path.module}/${local.prefix}-${var.second_file}"
  content  = "Hello  good evening My name is Sourabh Kansara"
}


output "generated_output" {

  value = local_file.Demo_file.content
}
