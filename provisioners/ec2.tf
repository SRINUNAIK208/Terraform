resource "aws_instance" "roboshop" {
    ami = "ami-0220d79f3f480ecf5"
    instance_type = "t3.micro"
    vpc_security_group_ids = [aws_security_group.allow_all.id]


    tags = {
        Name = local.final_name
    }
    
    provisioner "local-exec" {
    command = "echo ${self.public_ip} > output"
    }
    connection {
    type        = "ssh"
    host        = self.public_ip
    user        = "ec2-user" # Default user for Ubuntu AMIs
    password    = "DevOps321" # Path to your private key file
   }

   provisioner "remote-exec" {
    inline = [
      "sudo dnf install nginx -y",
      "sudo systemctl enable nginx",
      "sudo systemctl start nginx",
     ]
    }
   
   provisioner "remote-exec" {
    when = destroy
    inline = [
        "sudo systemctl stop nginx"
    ]
   }


}

resource "aws_security_group" "allow_all" {
    name = "Terraform_security"
    description = "creating security id for terraform"
    
    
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