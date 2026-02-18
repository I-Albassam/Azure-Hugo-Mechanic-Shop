#!/bin/bash

# Build the site with Hugo
hugo

# Upload built files to the VM
# Replace IP with the actual Azure VM IP
scp -r ./public/* azureuser@20.250.145.69:/home/azureuser/public/

# Note: PaaS deployment uses Git push
# git push azure master