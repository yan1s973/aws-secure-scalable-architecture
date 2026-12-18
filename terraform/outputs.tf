output "alb_dns_name" {
  description = "Public entry point of the application"
  value       = aws_lb.web.dns_name
}

output "asg_name" {
  value = aws_autoscaling_group.app.name
}

output "db_endpoint" {
  value = aws_db_instance.main.address
}

output "assets_bucket" {
  value = aws_s3_bucket.assets.bucket
}

output "nat_gateways" {
  value = length(aws_nat_gateway.nat)
}
