variable "security_group_id" {
    default = ["sg-0c816d02911d3893c"]
}
variable "t_name" {
    default = {
      Name =  "roboshop-catalogue"
    }
}

variable "name_securityid" {
    default = "TerraformSecurity"
}

variable "des_securityid" {
    default = "Terraformdescription"
}

variable "tags_securityid"{
    default = {
        Name = "Terraform"
    }
}