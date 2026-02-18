# Azure Static Site Deployment: Comparative Analysis

## Project Overview
This project evaluates three distinct cloud infrastructure models on Microsoft Azure for hosting a static website generated via Hugo. The objective was to deploy a responsive mechanic shop website and compare each hosting strategy based on cost-efficiency, service level agreements (SLAs), and operational overhead.

## Evaluated Architectures

### 1. IaaS: Virtual Machine (Ubuntu 24.04 LTS)
* Infrastructure: Standard B2ats v2 instance in Switzerland North.
* Web Server: Nginx.
* Deployment Method: Manual asset transfer via SCP and terminal configuration.
* Implementation Details: Involved manual management of networking security groups (Ports 80/22), Linux directory permissions, and Nginx service configuration.

### 2. PaaS: Azure App Service (Linux)
* Runtime: PHP 8.4 stack.
* Deployment Method: Local Git deployment to Azure SCM.
* Solution: Implemented a PHP bridge (index.php) to serve static assets on the managed runtime, achieving a 99.95% uptime SLA.

### 3. Object Storage: Azure Blob Storage
* Service: Azure Storage Account with Static Website Hosting enabled.
* Deployment Method: Direct recursive upload of built assets to the $web container.
* Advantage: Zero compute management (Serverless) and built-in 3-way data redundancy.

## Technical Implementation

### System Administration (IaaS)
Commands utilized to provision the web environment and secure the root directory:

```bash
sudo apt update && sudo apt install nginx -y
sudo rm -rf /var/www/html/*
sudo cp -r /home/azureuser/. /var/www/html/
sudo chown -R www-data:www-data /var/www/html
sudo chmod -R 755 /var/www/html