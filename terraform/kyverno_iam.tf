data "aws_caller_identity" "kyverno_account" {}

resource "aws_iam_role" "kyverno" {
  name = "${var.project_name}-kyverno-role"

  assume_role_policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Effect = "Allow"
        Principal = {
          Federated = module.eks.oidc_provider_arn
        }
        Action = "sts:AssumeRoleWithWebIdentity"
        Condition = {
          StringEquals = {
            "${module.eks.oidc_provider}:aud" = "sts.amazonaws.com"
            "${module.eks.oidc_provider}:sub" = [
              "system:serviceaccount:kyverno:kyverno-admission-controller",
              "system:serviceaccount:kyverno:kyverno-background-controller"
            ]
          }
        }
      }
    ]
  })
}

resource "aws_iam_role_policy" "kyverno_verify" {
  name = "${var.project_name}-kyverno-verify-policy"
  role = aws_iam_role.kyverno.id

  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Sid    = "KMSGetPublicKeyOnly"
        Effect = "Allow"
        Action = [
          "kms:GetPublicKey",
          "kms:DescribeKey"
        ]
        Resource = aws_kms_key.cosign.arn
      },
      {
        Sid      = "ECRAuthToken"
        Effect   = "Allow"
        Action   = ["ecr:GetAuthorizationToken"]
        Resource = "*"
      },
      {
        Sid    = "ECRReadDemoRepo"
        Effect = "Allow"
        Action = [
          "ecr:BatchCheckLayerAvailability",
          "ecr:GetDownloadUrlForLayer",
          "ecr:BatchGetImage",
          "ecr:DescribeImages",
          "ecr:ListImages"
        ]
        Resource = "arn:aws:ecr:${var.aws_region}:${data.aws_caller_identity.kyverno_account.account_id}:repository/${var.project_name}"
      }
    ]
  })
}

output "kyverno_role_arn" {
  value = aws_iam_role.kyverno.arn
}