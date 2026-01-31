
resource "aws_route53_record" "dev-ns" {
  count = 4
  zone_id = "Z02430753K0CVZ8NBSTXB"
  name    = "${var.ec2_instance[count.index]}.${var.domain_name}"
  type    = "A"
  ttl     = 1
  records = [ aws_instance.roboshop1[count.index].private_ip ]
  allow_overwrite = true
}