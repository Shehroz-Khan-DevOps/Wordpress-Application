#!/bin/bash

# Update package lists
sudo yum update -y 

# Install Docker
sudo yum install docker -y

#make sure docker is working
sudo systemctl restart docker 
# Pull the latest WordPress image from Docker Hub
sudo docker pull wordpress:latest

# Run the WordPress container
sudo docker run -d -p 80:80 --name wordpress_container \
  -e WORDPRESS_DB_HOST="${db-address}" \
  -e WORDPRESS_DB_USER="${username}" \
  -e WORDPRESS_DB_PASSWORD="${password}" \
  -e WORDPRESS_DB_NAME="${db_name}" \
  wordpress