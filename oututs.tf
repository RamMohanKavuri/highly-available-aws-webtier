output "alb_dns_name" {
  description = "Public DNS name of the load balancer - open this in a browser"
  value       = aws_lb.web.dns_name
}

output "asg_name" {
  description = "Name of the Auto Scaling Group"
  value       = aws_autoscaling_group.web.name
}

output "target_group_arn" {
  description = "ARN of the target group"
  value       = aws_lb_target_group.web.arn
}

output "vpc_id" {
  value = aws_vpc.main.id
}

output "public_subnet_ids" {
  value = aws_subnet.public[*].id
}
##What Terraform prints back to you
#After terraform apply finishes, this tells Terraform to show you useful info — most importantly, the ALB's web address so you can open it in a browser and see your site live.