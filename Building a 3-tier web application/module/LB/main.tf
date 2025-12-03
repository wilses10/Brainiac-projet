# create application load balancer
# terraform aws create application load balancer
resource "aws_lb" "application_load_balancer" {
  name               = "${var.projet_name}-ALB"
  internal           = false
  load_balancer_type = "application"
  subnets = [var.public_subnet_az1_id, var.public_subnet_az2_id]

  

  enable_deletion_protection = false

  
}

# create target group
# terraform aws create target group
resource "aws_lb_target_group" "alb_target_group" {
  name        = "${var.projet_name}-TG"
  target_type = "instance"
  port        = 80
  protocol    = "HTTP"
  vpc_id      = var.vpc_id

  health_check {
    healthy_threshold   = 5
    interval            = 30
    matcher             = 200
    path                = "/"
    port                = 80
    protocol            = "HTTP"
    timeout             = 5
    unhealthy_threshold = 2
  }
}

# create a listener on port 80 with redirect action
# terraform aws create listener
resource "aws_lb_listener" "alb_http_listener" {
  load_balancer_arn = aws_lb.application_load_balancer.arn
  port              = 80
  protocol          = "HTTP"

  default_action {
    type = "redirect"

    redirect { 
      port        = 443
      protocol    = "HTTPS"
      status_code = "HTTP_301"
    }
  }
}
# AUTO SCALING GROUP
# =============================
resource "aws_autoscaling_group" "asg" {
name = "${var.projet_name}-asg"
max_size = 3
min_size = 1
desired_capacity = 1
vpc_zone_identifier = [var.public_subnet_az1_id,var.public_subnet_az2_id]
health_check_type = "ELB"


target_group_arns = [aws_lb_target_group.alb_target_group.arn]


launch_template {
id = var.template
version = "$Latest"
}
}

