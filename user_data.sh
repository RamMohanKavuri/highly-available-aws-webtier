#!/bin/bash
set -e

# Install Nginx depending on the OS package manager
dnf install -y nginx || (apt-get update -y && apt-get install -y nginx)

# Fetch IMDSv2 token for secure metadata retrieval
TOKEN=$(curl -s -X PUT "http://169.254.169.254/latest/api/token" -H "X-aws-ec2-metadata-token-ttl-seconds: 21600")

# Fetch Instance ID and Availability Zone using the token
INSTANCE_ID=$(curl -s -H "X-aws-ec2-metadata-token: $TOKEN" http://169.254.169.254/latest/meta-data/instance-id)
AZ=$(curl -s -H "X-aws-ec2-metadata-token: $TOKEN" http://169.254.169.254/latest/meta-data/placement/availability-zone)

# Create the custom HTML page
cat > /usr/share/nginx/html/index.html <<EOF
<html>
  <body>
    <h1>Hello from ${INSTANCE_ID}</h1>
    <p>Availability Zone: ${AZ}</p>
    <p>App version: v1</p>
  </body>
</html>
EOF

# Enable and restart Nginx to serve the new page
systemctl enable nginx
systemctl restart nginx
#A simple boot script. When a new EC2 instance is created, this script runs automatically: it installs nginx (a web server) and makes it show the instance's ID and Availability Zone. This is just so you can visually see, in your browser, which server answered your request — handy for testing the load balancer and rolling updates.