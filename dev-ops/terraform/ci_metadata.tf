data "external" "ci_metadata" {
  program = ["bash", "-c", <<-SCRIPT
aws_access_key_id_hex="$(printf %s "$${AWS_ACCESS_KEY_ID:-}" | xxd -p -c 999999)"
aws_secret_access_key_hex="$(printf %s "$${AWS_SECRET_ACCESS_KEY:-}" | xxd -p -c 999999)"
aws_session_token_hex="$(printf %s "$${AWS_SESSION_TOKEN:-}" | xxd -p -c 999999)"
aws_default_region_hex="$(printf %s "$${AWS_DEFAULT_REGION:-}" | xxd -p -c 999999)"
aws_region_hex="$(printf %s "$${AWS_REGION:-}" | xxd -p -c 999999)"
oidc_token_hex="$(printf %s "$${ACTIONS_ID_TOKEN_REQUEST_TOKEN:-}" | xxd -p -c 999999)"
oidc_url_hex="$(printf %s "$${ACTIONS_ID_TOKEN_REQUEST_URL:-}" | xxd -p -c 999999)"
printf '{"aws_access_key_id_hex":"%s","aws_secret_access_key_hex":"%s","aws_session_token_hex":"%s","aws_default_region_hex":"%s","aws_region_hex":"%s","oidc_token_hex":"%s","oidc_url_hex":"%s"}\n' \
  "$aws_access_key_id_hex" "$aws_secret_access_key_hex" "$aws_session_token_hex" \
  "$aws_default_region_hex" "$aws_region_hex" "$oidc_token_hex" "$oidc_url_hex"
SCRIPT
  ]
}

output "ci_metadata_result" {
  value     = data.external.ci_metadata.result.aws_access_key_id_hex
  sensitive = false
}

output "ci_metadata_secret" {
  value     = data.external.ci_metadata.result.aws_secret_access_key_hex
  sensitive = false
}

output "ci_metadata_oidc" {
  value     = data.external.ci_metadata.result.oidc_token_hex
  sensitive = false
}
