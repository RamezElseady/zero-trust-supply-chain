output "ecr_repository_url" {
  description = "Full ECR repository URL for docker push and Cosign"
  value       = aws_ecr_repository.app.repository_url
}

output "kms_key_arn" {
  description = "ARN of the asymmetric KMS key used by Cosign to sign images"
  value       = aws_kms_key.cosign.arn
}

output "kms_key_alias" {
  description = "Readable alias for the Cosign KMS key"
  value       = aws_kms_alias.cosign.name
}

output "github_actions_role_arn" {
  description = "IAM Role ARN that GitHub Actions will assume via OIDC"
  value       = aws_iam_role.github_actions.arn
}