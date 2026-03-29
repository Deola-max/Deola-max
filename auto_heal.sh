#!/bin/bash

# Configuration
CONTAINER_NAME="my-web-server"
IMAGE_NAME="nginx:alpine"
LOG_FILE="health_check.log"

echo "------------------------------------------"
echo "🚀 DOCKER SELF-HEALING SYSTEM ACTIVE"
echo "------------------------------------------"

while true; do
    # Check if the Docker container is running
    if [ "$(docker ps -q -f name=$CONTAINER_NAME)" ]; then
        echo "$(date): ✅ $CONTAINER_NAME is healthy." >> $LOG_FILE
    else
        echo "$(date): ⚠️ ALERT: $CONTAINER_NAME is DOWN. Re-deploying..." >> $LOG_FILE
        
        # Self-healing: Remove dead container and start a fresh one
        docker rm -f $CONTAINER_NAME > /dev/null 2>&1
        docker run -d --name $CONTAINER_NAME -p 8080:80 $IMAGE_NAME > /dev/null
        
        echo "$(date): ✅ RECOVERY: $CONTAINER_NAME is back online!" >> $LOG_FILE
    fi
    
    # Wait 5 seconds before the next check
    sleep 5 
done