resource "aws_organizations_account" "log_archive" {
  name  = "Log archive account"
  email = "sample+log-archive@mail.com"

  # Testing Purposes
  close_on_deletion = true

  depends_on = [ aws_organizations_organization.org ]
}

resource "aws_organizations_account" "audit" {
  name  = "Audit account"
  email = "sample+audit-security@mail.com"

  # Testing Purposes
  close_on_deletion = true

  depends_on = [ aws_organizations_organization.org ]
}

