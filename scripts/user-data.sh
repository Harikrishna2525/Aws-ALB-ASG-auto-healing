#!/bin/bash
set -e

# Update system
sudo apt-get update -y

# Install Docker
sudo apt-get install -y docker.io
sudo systemctl start docker
sudo systemctl enable docker

# Allow ubuntu user to run docker
usermod -aG docker ubuntu

# Pull application image
# Replace IMAGE_NAME if required
docker pull IMAGE_NAME 
docker run -d -p 3000:80 IMAGE_NAME