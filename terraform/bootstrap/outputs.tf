output "name_servers" {
  value = aws_route53_zone.root.name_servers
}

output "tfstate_bucket" {
  value = aws_s3_bucket.tfstate.bucket
}

output "account_id" {
  value = data.aws_caller_identity.current.account_id
}

output "ecr_registry" {
  value = "${data.aws_caller_identity.current.account_id}.dkr.ecr.${var.region}.amazonaws.com"
}

output "gha_role_arns" {
  value = { for k, r in aws_iam_role.gha : k => r.arn }
}
