variable "ingress_ports" {
  default = [
    {
      from_port = 22
      to_port   = 22
    },
    {
      from_port = 80
      to_port   = 80
    },
    {
      from_port = 8080
      to_port   = 8080
    }
  ]
}

variable "ec2_instance" {
    default = ["mongodb", "frontend", "user", "catalogue"]
}

variable "common_tags" {
    default = {
        project = "roboshop"
    }
        

}