######################################################### Restart node_exporter service and open the port in firewall #######################################################

# Author: Reda Essawy

#!/bin/bash 
# Start and enable the node_exporter service
sudo systemctl daemon-reload
sudo systemctl start node_exporter
sudo systemctl enable node_exporter

# Add 9100/tcp port permanent to the firewall service
sudo firewall-cmd --add-port=9100/tcp --permanent
# To apply it permanently
sudo firewall-cmd --reload
