# template for brainiac web-server
resource "aws_launch_template" "template" {
  name_prefix   = "brainiac-lt-"
  image_id      = var.ami
  instance_type = var.instance_type
  key_name      = var.key_name

  network_interfaces {
    associate_public_ip_address = true
    security_groups             = [var.template_sg]
  }


  tag_specifications {
    resource_type = "instance"

    tags = {
      Name = "${var.projet_name}-web-template"
    }
  }
}

# template for brainiac app-server
resource "aws_launch_template" "template_app" {
  name_prefix   = "brainiac-app-lt-"
  image_id      = var.ami
  instance_type = var.instance_type
  key_name      = var.key_name

  network_interfaces {
    associate_public_ip_address = false
    security_groups             = [var.template_app_sg]
  }


  tag_specifications {
    resource_type = "instance"

    tags = {
      Name = "${var.projet_name}-app-template"
    }
  }
}
