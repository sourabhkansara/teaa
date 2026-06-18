#this is commnet and It single  line commnet.
/*     
multi line comment   
*/
terraform {
  required_providers {
    #3 premitive types of argument of value   String , Number, Boolean
    # collaction list and set , map
    #complex type : tuple, object
    #this is about downloading and versioning the Provider not configuring the Provider
    local = {
      source  = "hashicorp/local"
      version = "~> 2.0"
    }
  }
}

# to configure the provider dowloaded in the above config block

#we use provider block
/*provider "local" {

  #any configureation will go here
 
}*/

module "sub_module1" {
  source = "./modules/module1"

}

#adding new file to the repo








