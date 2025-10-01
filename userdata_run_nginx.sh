#!/bin/bash
set -eux
#  -e : exit immediately if any command exits with a non-zero status (fail fast)
#  -u : treat unset variables as an error and exit (catch missing vars like ${dockerhub_image})
#  -x : print each command before executing it (useful for debugging / logs)

# Install Docker
amazon-linux-extras install -y docker
systemctl enable docker
systemctl start docker

# Pull and run your image
docker pull ${dockerhub_image}
docker run -d --restart unless-stopped -p 80:80 ${dockerhub_image}