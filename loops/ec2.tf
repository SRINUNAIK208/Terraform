resource "aws_instance" "roboshop" {
    for_each = var.instance
    ami = var.ami_id
    instance_type = each.value
    vpc_security_group_ids = [aws_security_group.allow_all.id]


    tags = {

      Name = each.key
    }
}

resource "aws_security_group" "allow_all" {
    name = var.secutity_name
    description = var.security_description
    
    
    ingress {
       from_port        = 0
       to_port          = 0
       protocol         = "-1"
       cidr_blocks      = ["0.0.0.0/0"]
       ipv6_cidr_blocks = ["::/0"]

    }
    egress {
       from_port        = 0
       to_port          = 0
       protocol         = "-1"
       cidr_blocks      = ["0.0.0.0/0"]
       ipv6_cidr_blocks = ["::/0"]

    }

    tags = {
        Name = "allow_T"
    }
}