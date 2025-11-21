#!/bin/bash

# Check if an argument is provided
if [ "$#" -ne 1 ]; then
    echo "Usage: $0 <image_url>"
    exit 1
fi

IMAGE_URL=$1
IMAGE_NAME="input.jpg"

# Download the image
echo "Downloading image from $IMAGE_URL..."
wget -O $IMAGE_NAME "$IMAGE_URL"

# Check if download was successful
if [ $? -ne 0 ]; then
    echo "Error: Failed to download image."
    exit 1
fi

# Run Darknet detector
# Assuming we are in the darknet directory
./darknet detector test cfg/coco.data cfg/yolov3.cfg yolov3.weights $IMAGE_NAME
