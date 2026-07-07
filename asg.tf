resource "aws_autoscaling_group" "web" {
  name                = "${var.project_name}-asg"
  vpc_zone_identifier = aws_subnet.public[*].id
  min_size            = var.min_size
  max_size            = var.max_size
  desired_capacity    = var.desired_capacity

  health_check_type         = "ELB"
  health_check_grace_period = 60

  target_group_arns = [aws_lb_target_group.web.arn]

  launch_template {
    id      = aws_launch_template.web.id
    version = "$Latest"
  }

  # Zero-downtime rolling update: when the launch template changes,
  # ASG replaces instances gradually, keeping at least 90% healthy
  # capacity in service, and waits for each new instance to pass
  # health checks + warm up before moving to the next one.
  instance_refresh {
    strategy = "Rolling"
    preferences {
      min_healthy_percentage = 90
      instance_warmup        = 60
    }
    triggers = ["launch_template"]
  }

  tag {
    key                 = "Name"
    value               = "${var.project_name}-instance"
    propagate_at_launch = true
  }

  lifecycle {
    create_before_destroy = true
  }
}
##The manager that keeps servers running (and updates them safely)
#This is the heart of "high availability." The Auto Scaling Group (ASG) makes sure you always have at least 2 healthy servers running, spread across both AZs. If one dies, it launches a replacement automatically. The instance_refresh block is what gives you zero-downtime rolling updates: when you change the recipe (launch template), it replaces old servers with new ones gradually — never taking down more than 10% of capacity at once — instead of destroying everything and rebuilding.