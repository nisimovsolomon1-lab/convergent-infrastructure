terraform {
  required_providers {
    vkcs = {
      source  = "vk-cs/vkcs"
      version = "0.19.0"
    }
  }
}

provider "vkcs" {
  project_id = "d8a0ae50bee34dbdb59332dc44109fc3"
  region     = "RegionOne"
  auth_url   = "https://infra.mail.ru:35357/v3/"
}
