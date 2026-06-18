terraform {
  required_providers {
    local = {
      source  = "hashicorp/local"
      version = "~> 2.0"
    }
  }

}

resource "local_file" "welcome_note" {
  filename = "${path.module}/welcome.txt"
  content  = "Hello This is Sourabh and I am doing good. .\n"
}
#adding new file to the repo
