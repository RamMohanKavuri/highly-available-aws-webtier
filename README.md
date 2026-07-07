# 🚀 Automatically Scaling & Reliable AWS Website Tier

This project uses **Terraform** to automatically set up a reliable, secure, and smart website hosting network on Amazon Web Services (AWS). 

Instead of clicking around the AWS Console manually, this code builds the entire network with a single command.

---

## 🏗️ What This Project Builds

Imagine your website gets hit with a massive wave of sudden visitors, or one of AWS's physical data centers loses power. This project is built to handle those exact problems automatically:

1. **Traffic Splitting (Load Balancer):** It sets up a single link for your users. When a user clicks it, an AWS Application Load Balancer splits the traffic evenly between different server locations.
2. **Multi-Location Setup:** Your website servers are placed in two completely separate AWS physical data centers (Availability Zones). If one center crashes, the other center keeps your website online with **zero downtime**.
3. **Self-Healing Servers:** If you manually delete or crash one of the website servers, the system notices it is missing within seconds and automatically builds a brand new one to replace it.
4. **Auto-Scaling (Handling Traffic Spikes):** We set up smart alarms. If the servers get stressed out by too many visitors, AWS will automatically launch a 3rd server to help handle the load. Once the crowd leaves, it deletes the extra server to save you money.

---

## 🛠️ The Files in This Project

* `main.tf` & `versions.tf` - Tells Terraform to connect to your AWS account.
* `vpc.tf` - Builds the private network, subnets, and internet highways.
* `alb.tf` - Creates the Load Balancer that manages the incoming visitors.
* `asg.tf` & `launch_template.tf` - Controls the automatic server management group.
* `securitygroups.tf` - The firewall rules that keep your network safe from bad traffic.
* `cloudwatch.tf` - The alarms that watch the server health and traffic levels.
* `user_data.sh` - A startup script that automatically installs Nginx (the web server software) the moment a new server boots up.

---

## 🚀 How to Run It Safely

### Prerequisites
* Install **Terraform** on your computer.
* Link your terminal to your **AWS Account** credentials.

### Step-by-Step Commands
1. Download this project code and open your terminal inside the folder.
2. Prepare Terraform to download the AWS plugins:
   bash
   **terraform init**
Check if your code has any typing errors:
Bash
**terraform validate**
See exactly what AWS resources Terraform is about to build:
Bash
**terraform plan**
Launch the entire infrastructure live onto AWS:
Bash
**terraform apply --auto-approve**
Crucial Cleanup: When you are done testing your website and want to stop AWS from charging you money, run this command to erase everything cleanly:
Bash
**terraform destroy --auto-approve**

### Execution Pipeline
1. Clone the repository locally:
   ```bash
   git clone (https://github.com/RamMohanKavuri/highly-available-aws-webtier.git)
   cd highly-available-aws-webtier
