# create security group for brainiac-webServer-template
resource "aws_security_group" "template" {
  name        = "brainiac-webServer-sg"
  description = "enable ssh/http/https access on port 22/80/443"
  vpc_id      = var.vpc_id

  ingress {
    description      = "http access"
    from_port        = "80"
    to_port          = "80"
    protocol         = "tcp"
    cidr_blocks      = ["0.0.0.0/0"]
  }
  ingress {
    description      = "ssh access"
    from_port        = "22"
    to_port          = "22"
    protocol         = "tcp"
    cidr_blocks      = [var.my_ip]
  }

  ingress {
    description      = "https access"
    from_port        = 443
    to_port          = 443
    protocol         = "tcp"
    cidr_blocks      = ["0.0.0.0/0"]
  }

  egress {
    from_port        = 0
    to_port          = 0
    protocol         = -1
    cidr_blocks      = ["0.0.0.0/0"]
  }

  tags   = {
    Name = "brainiac-webServer-sg"
  }
}
# security group for brainiac-appServer-template


resource "aws_security_group" "template_app" {
  name        = "brainiac-app-Server-sg"
  description = "enable ICMP IPv4  from webserveur sg"
  vpc_id      = var.vpc_id

  #ingress {
    #description      = "allow ping from webserver-sg"
    #from_port        = -1
    #to_port          = -1
   # protocol         = "icmp"
    #cidr_blocks = ["0.0.0.0/0"]

  #}

  egress {
    from_port        = 0
    to_port          = 0
    protocol         = -1
    cidr_blocks      = ["0.0.0.0/0"]
  }

  tags   = {
    Name = "brainiac-app-Server-sg"
  }
}

resource "aws_security_group_rule" "icmp_from_webserver" {
  type                     = "ingress"
  from_port                = -1
  to_port                  = -1
  protocol                 = "icmp"
  security_group_id        = aws_security_group.template_app.id
  source_security_group_id = aws_security_group.template.id
  description              = "Allow ICMP (ping) from WebServer SG"
}
resource "aws_security_group_rule" "app_rds" {
  type                     = "ingress"
  from_port                = 3306
  to_port                  = 3306
  protocol                 = "TCP"
  security_group_id        = aws_security_group.template_app.id
  source_security_group_id = aws_security_group.RDS.id
  description              = "Allow ICMP (ping) from WebServer SG"
}


# security group for the bastion
resource "aws_security_group" "bastion" {
  name        = "brainiac-bation-sg"
  description = "enable ssh access on port 22"
  vpc_id      = var.vpc_id

  ingress {
    description      = "ssh access"
    from_port        = "22"
    to_port          = "22"
    protocol         = "tcp"
    cidr_blocks      = [var.my_ip]
  }

  egress {
    from_port        = 0
    to_port          = 0
    protocol         = -1
    cidr_blocks      = ["0.0.0.0/0"]
  }

  tags   = {
    Name = "brainiac-bastion-sg"
  }
}


resource "aws_security_group" "RDS" {
  name        = "brainiac-RDS-sg"
  description = "enable mysql from app-sg"
  vpc_id      = var.vpc_id


  egress {
    from_port        = 0
    to_port          = 0
    protocol         = -1
    cidr_blocks      = ["0.0.0.0/0"]
  }

  tags   = {
    Name = "brainiac-RDS-sg"
  }
}

resource "aws_security_group_rule" "RDS" {
  type                     = "ingress"
  from_port                = 3306
  to_port                  = 3306
  protocol                 = "TCP"
  security_group_id        = aws_security_group.RDS.id
  source_security_group_id = aws_security_group.template_app.id
  description              = "Allow mysql from WebServer SG"
}
