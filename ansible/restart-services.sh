######################################################### Restart node_exporter service and open the port in firewall #######################################################

# Author: Reda Essawy
# Email: redaessawy81@gmail.com

# This script is used to start and enable the node_exporter service, check if it is running correctly, and add the required port to the firewall.

#!/bin/bash 
# Start and enable the node_exporter service
sudo systemctl daemon-reload
sudo systemctl start node_exporter
sudo systemctl enable node_exporter
sudo systemctl status node_exporter > /dev/null

# Check if the node_exporter service running correctly
if [ $? -eq 0 ]; then
	echo "The node_exporter service running correctly"
else
	echo "The node_exporter service not running check the SELinux, or the file owner"
fi

# Add 9100/tcp port permanent to the firewall service
sudo firewall-cmd --add-port=9100/tcp --permanent
# To apply it permanently
sudo firewall-cmd --reload
