resource "aws_iam_user" "jenkins" {
  name = "${var.project}-jenkins-ecr"
}

data "aws_iam_policy_document" "jenkins_ecr_push" {
  statement {
    sid       = "EcrLogin"
    effect    = "Allow"
    actions   = ["ecr:GetAuthorizationToken"]
    resources = ["*"]
  }

  statement {
    sid    = "EcrPushToProjectRepos"
    effect = "Allow"
    actions = [
      "ecr:BatchCheckLayerAvailability",
      "ecr:BatchGetImage",
      "ecr:CompleteLayerUpload",
      "ecr:DescribeImages",
      "ecr:DescribeRepositories",
      "ecr:GetDownloadUrlForLayer",
      "ecr:InitiateLayerUpload",
      "ecr:PutImage",
      "ecr:UploadLayerPart",
    ]
    resources = [for r in aws_ecr_repository.app : r.arn]
  }
}

resource "aws_iam_user_policy" "jenkins_ecr_push" {
  name   = "ecr-push-project-repos"
  user   = aws_iam_user.jenkins.name
  policy = data.aws_iam_policy_document.jenkins_ecr_push.json
}
