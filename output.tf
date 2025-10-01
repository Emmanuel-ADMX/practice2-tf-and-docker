output "task1_public_ip" {
  value = module.ec2_nginx.instance_public_ip
}

output "task1_http_url" {
  value = "http://${module.ec2_nginx.instance_public_ip}"
}

output "bucket_name" {
  value = var.bucket_name
}