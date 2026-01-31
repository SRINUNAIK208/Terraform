variable "ami_id" {
    default = "ami-0220d79f3f480ecf5"
}

variable "instance_type" {
    default = "t3.micro"
}

variable "tags_Name" {
    default = {
        Name = "HelloWorld"
    }
}

variable "secutity_name" {
    default = "Terraform_security"
}

variable "security_description" {
    default = "creating security id for terraform"
}
