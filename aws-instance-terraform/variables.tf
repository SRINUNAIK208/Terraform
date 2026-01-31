variable "ami_id" {
    default = "ami-0220d79f3f480ecf5"
}

variable "instance_type" {
    default = "t3.micro"
}

variable "sg_ids" {
   
}

variable "tag_name" {
    default = {
        project = "roboshop"
        terraform = true
    }
}
variable "component" {
   
}

variable "sec_name" {

}
variable "sec_des"{

}
variable "sec_tagname"{
    
}