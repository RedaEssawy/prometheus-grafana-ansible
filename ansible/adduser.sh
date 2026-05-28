####################################################### Create a system user for node_exporter #######################################################
#!/bin/bash

# Check if the user is exist for repeated script
cat /etc/passwd | grep -w "^node_exporter" > /dev/null


if [ $? -eq 0 ]; then
    # If the $? equal zero means the user exist and the script will print the message
 	echo "the user already exist"
else
	# If the $? not equal zero means the user not exist and the script will create the user and print the message
	sudo useradd -rs /bin/false node_exporter
	echo "the user node_exporter created successfully"
fi

