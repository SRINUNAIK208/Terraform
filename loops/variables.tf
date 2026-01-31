variable "ami_id" {
    default = "ami-0220d79f3f480ecf5"
}

variable "instance_type" {
    default = "t3.micro"
}

variable "tags_Name" {
    default = {
        Name = "frontend"
    }
}

variable "secutity_name" {
    default = "Terraform_security"
}

variable "security_description" {
    default = "creating security id for terraform"
}

variable "instance" {
    default = {
        mongodb = "t3.micro"
        frontend = "t3.micro"
        catalogue = "t3.micro"
    }
}
variable "domain_name" {
    default = "srinunayak.online"
}
