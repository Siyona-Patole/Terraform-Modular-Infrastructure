#!/bin/bash
# Update and install Apache
apt update -y
apt install apache2 -y

# Enable and start Apache service
systemctl start apache2
systemctl enable apache2

# Create a simple styled HTML page
cat << EOF > /var/www/html/index.html
<!DOCTYPE html>
<html>
<head>
  <meta charset="utf-8">
  <title>Terraform Deployment</title>
  <style>
    body {
      background-color: #f4f4f4;
      font-family: Arial, sans-serif;
      text-align: center;
      padding-top: 100px;
    }
    h1 {
      color: #2E8B57;
      font-size: 42px;
    }
    p {
      color: #444;
      font-size: 20px;
    }
    .box {
      background: white;
      border-radius: 12px;
      box-shadow: 0 4px 10px rgba(0,0,0,0.15);
      display: inline-block;
      padding: 30px 60px;
    }
  </style>
</head>
<body>
  <div class="box">
    <h1>Terraform Project 🚀</h1>
    <p>Apache Web Server successfully deployed using Terraform!</p>
  </div>
</body>
</html>
EOF