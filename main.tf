// ================================================================
// Task 2.1: Create S3 Bucket
// ================================================================
module "bucket" {
  source = "./modules/s3_bucket"
  name   = var.bucket_name
}

// ================================================================
// Task 1: EC2 with Dockerized NGINX
// ================================================================
module "ec2_nginx" {
  source            = "./modules/ec2_instance"
  module_prefix     = "nginx-docker-ec2"
  vpc_id            = var.vpc_id
  subnet_id         = var.subnet_id
  allowed_http_cidr = var.laptop_ip_cidr

  user_data = templatefile("${path.module}/userdata_run_nginx.sh", {
    dockerhub_image = var.dockerhub_image
  })
}

// ================================================================
// Task 2: EC2 that uploads image tar to S3
// ================================================================
module "ec2_uploader" {
  source               = "./modules/ec2_instance"
  module_prefix        = "uploader-ec2"
  vpc_id               = var.vpc_id
  subnet_id            = var.subnet_id
  allowed_http_cidr    = var.laptop_ip_cidr
  iam_instance_profile = aws_iam_instance_profile.profile.name // IAM role for EC2 instance

  user_data = templatefile("${path.module}/userdata_pull_save_upload.sh", {
    dockerhub_image = var.dockerhub_image,
    bucket_name     = var.bucket_name
  })
}
