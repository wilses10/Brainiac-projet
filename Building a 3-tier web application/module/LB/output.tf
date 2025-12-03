output "alb_target_group" {
  value = aws_lb_target_group.alb_target_group.id
}
output "application_load_balancer" {
  value = aws_lb.application_load_balancer.id
}