variable "network_id" {
  type    = string
  default = "711658fd-82d3-4adc-bda8-c78491b7fe52"
}

variable "image_id" {
  type    = string
  default = "d3db2dca-e0df-45f8-980d-f535d2513df6"
}

variable "key_pair" {
  type    = string
  default = "nisimov-ed25519"
}

variable "ssh_allowed_cidr" {
  default = "0.0.0.0/0"
}

variable "mysql_root_password" {
  type        = string
  sensitive   = true
  description = "Root password for managed MySQL"
}

variable "mysql_app_password" {
  type        = string
  sensitive   = true
  description = "Password for Flask application database user"
}
