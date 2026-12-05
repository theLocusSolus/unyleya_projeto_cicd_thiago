# Gate de liberação do CD: aprovação manual notificada por e-mail (SNS)
resource "aws_sns_topic" "approval" {
  name = "${var.project}-deploy-approval"
}

resource "aws_sns_topic_subscription" "approval_email" {
  topic_arn = aws_sns_topic.approval.arn
  protocol  = "email"
  endpoint  = var.approval_email
}

# Permissões extras da role do CodePipeline para o estágio de aprovação e o deploy no ECS
data "aws_iam_role" "pipeline" {
  name = var.pipeline_role_name
}

data "aws_iam_policy_document" "pipeline_cd" {
  statement {
    sid       = "PublishApproval"
    actions   = ["sns:Publish"]
    resources = [aws_sns_topic.approval.arn]
  }
  statement {
    sid = "EcsDeploy"
    actions = [
      "ecs:DescribeServices",
      "ecs:DescribeTaskDefinition",
      "ecs:DescribeTasks",
      "ecs:ListTasks",
      "ecs:RegisterTaskDefinition",
      "ecs:TagResource",
      "ecs:UpdateService",
    ]
    resources = ["*"]
  }
  statement {
    sid       = "PassTaskRole"
    actions   = ["iam:PassRole"]
    resources = [aws_iam_role.task_execution.arn]
    condition {
      test     = "StringEquals"
      variable = "iam:PassedToService"
      values   = ["ecs-tasks.amazonaws.com"]
    }
  }
}

resource "aws_iam_role_policy" "pipeline_cd" {
  name   = "cd-ecs-approval"
  role   = data.aws_iam_role.pipeline.name
  policy = data.aws_iam_policy_document.pipeline_cd.json
}
