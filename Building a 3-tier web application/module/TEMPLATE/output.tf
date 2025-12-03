output "template" {
  value = aws_launch_template.template.id
}
output "template_app" {
  value = aws_launch_template.template_app.id
}
output "ami" {
  value = var.ami
}
output "instance_type" {
  value = var.instance_type
}