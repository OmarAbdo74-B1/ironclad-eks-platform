output "account_id" {
  value = data.aws_caller_identity.current.account_id
}

output "state_bucket" {
  value = aws_s3_bucket.state.bucket
}

output "ecr_registry" {
  value = "${data.aws_caller_identity.current.account_id}.dkr.ecr.${var.region}.amazonaws.com"
}

output "ecr_repository_urls" {
  value = { for k, r in aws_ecr_repository.app : k => r.repository_url }
}

output "jenkins_user" {
  value = aws_iam_user.jenkins.name
}
