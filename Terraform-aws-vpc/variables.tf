variable "cidr_block" {
    default = "10.0.0.0/16"
}

variable "tag_name" {
    default = {
        Name = "roboshop"
    }
}

variable "project" {

}

variable "environment" {

}

variable "public_subnet_cidrs" {

}
variable "private_subnet_cidrs" {
    
}

variable "database_subnet_cidrs" {
    
}