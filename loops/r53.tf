resource "aws_route53_record" "dev-ns" {
  for_each = aws_instance.roboshop
  zone_id = "Z02430753K0CVZ8NBSTXB"
  name    = "${each.key}.${var.domain_name}"
  type    = "A"
  ttl     = 1
  records = [each.value.private_ip]
}