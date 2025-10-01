locals {
  landing_zone_manifest = templatefile("${path.module}/landing_zone_manifest.json.tmpl", {
    log_account_id = aws_organizations_account.log_archive.id
    sec_account_id = aws_organizations_account.audit.id
  })
}

resource "aws_controltower_landing_zone" "om_landing_zone" {
  manifest_json = local.landing_zone_manifest
  version       = "3.3"

  depends_on = [ 
    aws_iam_role.ct_admin_role,
    aws_iam_role.ct_cloudtrail_role,
    aws_iam_role.ct_config_aggregator_role,
    aws_iam_role.ct_stackset_role
  ]
}
