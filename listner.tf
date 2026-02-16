resource "aws_lb_listener" "example_tls_listener" {
  load_balancer_arn = aws_lb.test.arn
  port              = "443"
  protocol          = "TLS"
  # Reference the validated certificate ARN
  certificate_arn = var.certarn
  # Optional: specify a security policy
  ssl_policy = "ELBSecurityPolicy-TLS13-1-2-2021-06"

  default_action {
    type             = "forward"
    target_group_arn = aws_lb_target_group.demomodule_TargetGroup.arn
  }
}

