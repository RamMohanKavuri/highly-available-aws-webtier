data "aws_ami" "al2023" {
  most_recent = true
  owners      = ["amazon"]

  filter {
    name   = "name"
    values = ["al2023-ami-*-x86_64"]
  }

  filter {
    name   = "virtualization-type"
    values = ["hvm"]
  }
}

resource "aws_launch_template" "web" {
  name_prefix   = "${var.project_name}-lt-"
  image_id      = data.aws_ami.al2023.id
  instance_type = var.instance_type
  key_name      = var.key_name != "" ? var.key_name : null

  vpc_security_group_ids = [aws_security_group.web.id]

  user_data = base64encode(file("${path.module}/user_data.sh"))

  metadata_options {
    http_tokens = "required" # enforce IMDSv2
  }

  tag_specifications {
    resource_type = "instance"
    tags = {
      Name = "${var.project_name}-instance"
    }
  }

  lifecycle {
    create_before_destroy = true
  }
}
#Instead of manually configuring each EC2 instance, this file is a template that says "every server should use this AMI (OS image), this instance size, this security group, and this startup script." The Auto Scaling Group uses this recipe whenever it needs to create a new instance.