resource "aws_instance" "roboshop1" {
 count =4 
  ami           = "ami-0220d79f3f480ecf5"
  instance_type = "t3.micro"
  vpc_security_group_ids = [aws_security_group.allow_all.id]

  tags = merge (
    var.common_tags,
    {
    Name = var.ec2_instance[count.index]
    component = var.ec2_instance[count.index]
    }
  )
  
}
  


resource "aws_security_group" "allow_all" {
  name        = "practise_allow"
  description = "Allow TLS inbound traffic and all outbound traffic"

  dynamic ingress {
    for_each = var.ingress_ports
    content {
      from_port        = ingress.value["from_port"]
      to_port          = ingress.value["to_port"]
      protocol         = "-1"
      cidr_blocks      = ["0.0.0.0/0"]
      ipv6_cidr_blocks = ["::/0"]

    }
   
  
  }
  egress {
    from_port        = 0
    to_port          = 0
    protocol         = "-1"
    cidr_blocks      = ["0.0.0.0/0"]
    ipv6_cidr_blocks = ["::/0"]
  }
  
  

  tags = merge(
    var.common_tags,
    {
      Name = "allow-all"
      
    }
  )
}