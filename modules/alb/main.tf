
terraform {
  backend "s3" {}
}

resource "aws_lb" "this" {
  count              = var.alb_enabled ? 1 : 0
  name               = var.name
  internal           = false
  load_balancer_type = "application"
  security_groups    = [var.security_group_id]
  subnets            = var.subnet_ids

  tags = {
    Name = var.name
  }
}

resource "aws_lb_target_group" "this" {
  count    = var.alb_enabled ? 1 : 0
  name     = "${var.name}-tg"
  port     = 80
  protocol = "HTTP"
  vpc_id   = var.vpc_id

  health_check {
    path                = "/"
    protocol            = "HTTP"
    interval            = 30
    timeout             = 5
    healthy_threshold   = 2
    unhealthy_threshold = 2
  }

  tags = {
    Name = "${var.name}-tg"
  }
}

resource "aws_lb_listener" "https" {
  count             = var.alb_enabled ? 1 : 0
  #load_balancer_arn = aws_lb.this.arn
  load_balancer_arn = aws_lb.this[count.index].arn
  port              = 443
  protocol          = "HTTPS"
  ssl_policy        = "ELBSecurityPolicy-2016-08"
  certificate_arn   = var.certificate_arn

  default_action {
    type             = "forward"
    #target_group_arn = aws_lb_target_group.this.arn
    target_group_arn = aws_lb_target_group.this[count.index].arn
  }
}

resource "aws_lb_target_group_attachment" "ec2" {
  count            = var.alb_enabled ? 1 : 0
  #target_group_arn = aws_lb_target_group.this.arn
  target_group_arn = aws_lb_target_group.this[count.index].arn
  target_id        = var.instance_id
  port             = 80
}

resource "aws_route53_record" "alb_alias" {
  count   = var.alb_enabled ? 1 : 0
  zone_id = var.zone_id
  name    = var.domain_name
  type    = "A"

  alias {
    name                   = aws_lb.this[count.index].dns_name
    zone_id                = aws_lb.this[count.index].zone_id
    #name                   = aws_lb.this.dns_name
    #zone_id                = aws_lb.this.zone_id
    evaluate_target_health = true
  }
}
