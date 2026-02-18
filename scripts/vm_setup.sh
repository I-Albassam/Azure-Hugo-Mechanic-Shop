#!/bin/bash

# Install Nginx
sudo apt update
sudo apt install nginx -y

# Remove default Nginx files
sudo rm -rf /var/www/html/*

# Copy my site files from the home directory to web root
sudo cp -r /home/azureuser/public/. /var/www/html/

# Set ownership to the Nginx user
sudo chown -R www-data:www-data /var/www/html

# Set folder and file permissions
sudo find /var/www/html -type d -exec chmod 755 {} +
sudo find /var/www/html -type f -exec chmod 644 {} +

# Restart Nginx to apply changes
sudo systemctl restart nginx