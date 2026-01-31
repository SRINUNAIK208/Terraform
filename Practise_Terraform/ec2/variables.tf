variable "ec2_instance" {

    default = ["frontend", "catalogue", "mongodb", "user"]
}
variable "ec2_instance" {

    default = {
        mongodb = "t2.micro"
        frontend = "t3.micro"
        catalogue = "t3.micro"
    }
}
variable "domain_name" {
    default = "srinunayak.online"
}

