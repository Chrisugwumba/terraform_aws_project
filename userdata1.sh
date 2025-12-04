#!/bin/bash
apt update
apt install -y apache2

#Get the instance id using the instanc metadata
INSTANCE_ID = $(curl -s http://169.254.169.254/latest/meta-data/instance-id)
# Install the aws cli
apt install -y aswcli

# Download the images from S3 bucket
# aws s3 cp s3://

#Create a simple html file with the portfolio content and display the images
# Create a simple HTML file
cat <<EOF > /var/www/html/index.html
<html>
<head><title>AUCDEV</title></head>
<body>
<h1>My first Terraform AWS Project</h1>
</body>
</html>
EOF

# Start Apache and enable it on boot.
systemctl start apache2
systemctl start enable apache2