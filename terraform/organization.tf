resource "aws_organizations_organization" "org" {
  aws_service_access_principals = [
    # "backup.amazonaws.com",
    # "config.amazonaws.com",
    # "cost-optimization-hub.bcm.amazonaws.com",
    # "cloudtrail.amazonaws.com",
    # "guardduty.amazonaws.com",
    # "inspector2.amazonaws.com",
    # "account.amazonaws.com",
    # "resource-explorer-2.amazonaws.com",
    # "securityhub.amazonaws.com",
    # "sso.amazonaws.com",
    # "controltower.amazonaws.com",
    # "member.org.stacksets.cloudformation.amazonaws.com",
    # "member.org.stacksets.cloudformation.amazonaws.com",
  ]
  
  enabled_policy_types = [
    "AISERVICES_OPT_OUT_POLICY",
    "BACKUP_POLICY",
    "RESOURCE_CONTROL_POLICY",
    "SERVICE_CONTROL_POLICY",
    "TAG_POLICY"
  ]

  feature_set = "ALL"
}

resource "aws_organizations_delegated_administrator" "identity_center" {
  account_id = aws_organizations_account.audit.id
  service_principal = "sso.amazonaws.com"
}

resource "aws_organizations_organizational_unit" "infrastructure" {
  name      = "Infrastructure"
  parent_id = aws_organizations_organization.org.roots[0].id
}

resource "aws_organizations_organizational_unit" "sandbox" {
  name      = "Sandbox"
  parent_id = aws_organizations_organization.org.roots[0].id
}