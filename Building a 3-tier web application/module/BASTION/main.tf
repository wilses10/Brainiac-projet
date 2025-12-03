# bastion instance
resource "aws_instance" "bastion" {
  subnet_id = var.public_subnet_az1_id
  ami      = var.ami
  instance_type = var.instance_type
  key_name      = var.key_name
  security_groups = [var.bastion_sg]
  associate_public_ip_address = true

    tags = {
      Name = "${var.projet_name}-bastion"
    }
  }


