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

# Pull or build application image
# Replace IMAGE_NAME if required
docker pull IMAGE_NAME || docker build -t IMAGE_NAME /path/to/dockerfile
docker run -d -p 3000:3000 IMAGE_NAME