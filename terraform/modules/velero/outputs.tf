output "bucket" {
  value = aws_s3_bucket.backups.bucket
}

output "role_arn" {
  value = module.role.role_arn
}
