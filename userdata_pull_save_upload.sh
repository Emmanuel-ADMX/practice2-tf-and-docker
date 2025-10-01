#!/bin/bash
set -eux

# Install Docker + AWS CLI v2 deps
amazon-linux-extras install -y docker
yum install -y unzip curl

systemctl enable docker
systemctl start docker

# Wait for instance metadata service to be available
until curl -s -f http://169.254.169.254/latest/meta-data/; do
    echo "Waiting for metadata service..."
    sleep 5
done

# Pull, save, upload
docker pull ${dockerhub_image}
docker save ${dockerhub_image} -o /tmp/image.tar

# Fix permissions so ec2-user can read the file
chmod 644 /tmp/image.tar

# Use the instance role credentials (AWS CLI should automatically use IMDSv2)
aws s3 cp /tmp/image.tar "s3://${bucket_name}/image.tar"