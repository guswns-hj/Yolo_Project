FROM ubuntu:18.04

# Install dependencies
RUN apt-get update && apt-get install -y \
    git \
    build-essential \
    wget \
    && rm -rf /var/lib/apt/lists/*

# Clone Darknet
WORKDIR /app
RUN git clone https://github.com/pjreddie/darknet.git .

# Build Darknet
RUN make

# Download pre-trained weights
RUN wget https://pjreddie.com/media/files/yolov3.weights

# Copy the wrapper script
COPY detect.sh .
RUN chmod +x detect.sh

# Set the entrypoint
ENTRYPOINT ["./detect.sh"]
