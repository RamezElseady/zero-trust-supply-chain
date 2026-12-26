resource "aws_kms_key" "cosign" {
  description              = "Asymmetric KMS key for Cosign container image signing"
  key_usage                = "SIGN_VERIFY"
  customer_master_key_spec = "ECC_NIST_P256"
  deletion_window_in_days  = 7
}

resource "aws_kms_alias" "cosign" {
  name          = "alias/${var.project_name}-cosign"
  target_key_id = aws_kms_key.cosign.key_id
}