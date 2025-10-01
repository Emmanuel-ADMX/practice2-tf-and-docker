resource "aws_iam_role" "ec2_to_s3" {
  name = "ec2-upload-to-s3"
  assume_role_policy = jsonencode({
    Version = "2012-10-17",
    Statement = [{
      Effect    = "Allow",
      Principal = { Service = "ec2.amazonaws.com" },
      Action    = "sts:AssumeRole"
    }]
  })
}

resource "aws_iam_policy" "put_to_bucket" {
  name = "put-image-tar-to-bucket"
  policy = jsonencode({
    Version = "2012-10-17",
    Statement = [{
      Effect = "Allow",
      Action = ["s3:PutObject", "s3:AbortMultipartUpload", "s3:ListBucketMultipartUploads"],
      Resource = [
        "arn:aws:s3:::${var.bucket_name}",
        "arn:aws:s3:::${var.bucket_name}/*"
      ]
    }]
  })
}

resource "aws_iam_role_policy_attachment" "attach" {
  role       = aws_iam_role.ec2_to_s3.name
  policy_arn = aws_iam_policy.put_to_bucket.arn
}
// Needed to attach the role to an EC2 instance
resource "aws_iam_instance_profile" "profile" {
  name = "ec2-upload-to-s3-profile"
  role = aws_iam_role.ec2_to_s3.name
}
