#!/bin/bash

CONTAINER_NAME="my_nginx"
Network_NAME="my_network"
LOG_FILE="/var/log/nginx-deploy.log"

mkdir -p /var/log
touch $LOG_FILE

# Create Docker network if it doesn't exist
if ! docker network ls | grep -q $Network_NAME; then
    docker network create $Network_NAME
fi

# Remove existing container (if any)
docker rm -f $CONTAINER_NAME

# Run new nginx container
docker run -d --name $CONTAINER_NAME --network $Network_NAME -p 8080:80 nginx:latest >> $LOG_FILE 2>&1

echo "Waiting for Nginx to start..."

# Check if Nginx is running
for i in {1..10}; do
    if curl -s http://localhost:8080 > /dev/null; then
        echo "Nginx is up and running!"
        break
    else
        echo "Nginx not yet available, retrying in 2 seconds..."
        sleep 2
    fi
done

# Update default index.html in container
docker exec $CONTAINER_NAME bash -c 'echo "[ Task Accomplished ]" > /usr/share/nginx/html/index.html'

# Wait for the update to reflect
sleep 2

# Fetch the web page
RESPONSE=$(curl -s http://localhost:8080)

# Show the response
echo "$RESPONSE"

# Log success or failure
if [[ $RESPONSE == *"Task Accomplished"* ]]; then
    echo "Update command executed successfully." >> $LOG_FILE
else
    echo "Failed to execute update command." >> $LOG_FILE
    exit 1
fi