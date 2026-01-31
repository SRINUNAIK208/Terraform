module "ec2" {
    source = "../aws-instance-terraform"
    sg_ids = var.security_group_id
    component = var.t_name
}

module "sec_id" {
    source = "../aws-instance-terraform"
    sec_name = var.name_securityid
    sec_des = var.des_securityid
    sec_tagname = var.tags_securityid

}