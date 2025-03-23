
#output "alb_dns_name" {
#  value = aws_lb.this[0].dns_name
#  condition = var.alb_enabled
#}

output "alb_dns_name" {
  value = var.alb_enabled ? aws_lb.this[0].dns_name : null
}
