output "template_sg" {
  value = aws_security_group.template.id
}
output "my_ip" {
  value = var.my_ip
}
output "template_app_sg" {
  value = aws_security_group.template_app.id
}
output "bastion_sg" {
  value = aws_security_group.bastion.id
}
output "rds_sg" {
  value = aws_security_group.RDS.id
}
