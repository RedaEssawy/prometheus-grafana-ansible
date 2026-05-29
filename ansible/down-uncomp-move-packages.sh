######################################################## Download, uncompress and move node_exporter package #######################################################

# Author: Reda Essawy

#!/bin/bash

# Check if the node_exporter exit
cat /usr/local/bin/node_exporter > /dev/null

if [ $? -eq 0 ]; then
       # If $? equal zero means the node_exporter exist
       # Change the user and group of node_exporter file 
       sudo chown node_exporter:node_exporter /usr/local/bin/node_exporter
       echo "The packages already exist"
else   
       # Download the package 
       wget https://github.com/prometheus/node_exporter/releases/download/v1.6.1/node_exporter-1.6.1.linux-amd64.tar.gz
       echo "The package downloaded successfully"
       # Uncompress the package file
       tar -xvf node_exporter-1.6.1.linux-amd64.tar.gz
       echo "The file uncompressed successfully"
       # Move the file to /usr/local/bin/ 
       # Use cp instead of mv for SELinux compatibility 
       sudo cp node_exporter-1.6.1.linux-amd64/node_exporter /usr/local/bin/
       echo "The file moved to /usr/local/bin/ path successfully"
       # Change the user and group of node_exporter file 
       sudo chown node_exporter:node_exporter /usr/local/bin/node_exporter
fi
