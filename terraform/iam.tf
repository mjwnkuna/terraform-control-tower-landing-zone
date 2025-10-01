################################################################################################
##                        AWS Control Tower Admin Role                                        ##
################################################################################################

data "aws_iam_policy_document" "controltower_admin_trust" {
  statement {
    actions = ["sts:AssumeRole"]

    principals {
      type        = "Service"
      identifiers = ["controltower.amazonaws.com"]
    }
  }
}

resource "aws_iam_role" "ct_admin_role" {
  name               = "AWSControlTowerAdmin"
  path               = "/service-role/"
  assume_role_policy = data.aws_iam_policy_document.controltower_admin_trust.json
}

data "aws_iam_policy_document" "ct_admin_role_policy_doc" {
  statement {
    effect    = "Allow"
    actions   = ["ec2:DescribeAvailabilityZones"]
    resources = ["*"]
  }
}

resource "aws_iam_policy" "ct_admin_role_policy" {
  name        = "AWSControlTowerAdminPolicy"
  description = "AWS Control Tower Admin Policy"
  policy      = data.aws_iam_policy_document.ct_admin_role_policy_doc.json
}

resource "aws_iam_role_policy_attachment" "ct_admin_role_policy_attachment" {
  role       = aws_iam_role.ct_admin_role.name
  policy_arn = aws_iam_policy.ct_admin_role_policy.arn
}

resource "aws_iam_role_policy_attachment" "ct_service_role_policy_attachment" {
  role       = aws_iam_role.ct_admin_role.name
  policy_arn = "arn:aws:iam::aws:policy/service-role/AWSControlTowerServiceRolePolicy"
}

################################################################################################
##                        AWS Control Tower CloudTrail Role                                   ##
################################################################################################

data "aws_iam_policy_document" "ct_cloudtrail_trust" {
  statement {
    actions = ["sts:AssumeRole"]

    principals {
      type        = "Service"
      identifiers = ["cloudtrail.amazonaws.com"]
    }
  }
}

resource "aws_iam_role" "ct_cloudtrail_role" {
  name               = "AWSControlTowerCloudTrailRole"
  path               = "/service-role/"
  assume_role_policy = data.aws_iam_policy_document.ct_cloudtrail_trust.json
}

data "aws_iam_policy_document" "ct_cloudtrail_role_policy_doc" {
  statement {
    effect    = "Allow"
    actions   = ["logs:CreateLogStream"]
    resources = ["arn:aws:logs:*:*:log-group:aws-controltower/CloudTrailLogs:*"]
  }

  statement {
    effect    = "Allow"
    actions   = ["logs:PutLogEvents"]
    resources = ["arn:aws:logs:*:*:log-group:aws-controltower/CloudTrailLogs:*"]
  }
}

resource "aws_iam_policy" "ct_cloudtrail_role_policy" {
  name        = "AWSControlTowerCloudTrailRolePolicy"
  description = "AWS Control Tower CloudTrail Role Policy"
  policy      = data.aws_iam_policy_document.ct_cloudtrail_role_policy_doc.json
}

resource "aws_iam_role_policy_attachment" "ct_cloudtrail_role_policy_attachment" {
  role       = aws_iam_role.ct_cloudtrail_role.name
  policy_arn = aws_iam_policy.ct_cloudtrail_role_policy.arn
}

################################################################################################
##                        AWS Control Tower StackSet Role                                     ##
################################################################################################

data "aws_iam_policy_document" "ct_stackset_trust" {
  statement {
    actions = ["sts:AssumeRole"]

    principals {
      type        = "Service"
      identifiers = ["cloudformation.amazonaws.com"]
    }
  }
}

resource "aws_iam_role" "ct_stackset_role" {
  name               = "AWSControlTowerStackSetRole"
  path               = "/service-role/"
  assume_role_policy = data.aws_iam_policy_document.ct_stackset_trust.json
}

data "aws_iam_policy_document" "ct_stackset_role_policy_doc" {
  statement {
    effect    = "Allow"
    actions   = ["sts:AssumeRole"]
    resources = ["arn:aws:iam::*:role/AWSControlTowerExecution"]
  }
}

resource "aws_iam_policy" "ct_stackset_role_policy" {
  name        = "AWSControlTowerStackSetRolePolicy"
  description = "AWS Control Tower StackSet Role Policy"
  policy      = data.aws_iam_policy_document.ct_stackset_role_policy_doc.json
}

resource "aws_iam_role_policy_attachment" "ct_stackset_role_policy_attachment" {
  role       = aws_iam_role.ct_stackset_role.name
  policy_arn = aws_iam_policy.ct_stackset_role_policy.arn
}

################################################################################################
##                        AWS Control Tower Config Aggregator Role For Organizations          ##
################################################################################################

data "aws_iam_policy_document" "ct_config_aggregator_trust" {
  statement {
    actions = ["sts:AssumeRole"]

    principals {
      type        = "Service"
      identifiers = ["config.amazonaws.com"]
    }
  }
}

resource "aws_iam_role" "ct_config_aggregator_role" {
  name               = "AWSControlTowerConfigAggregatorRoleForOrganizations"
  path               = "/service-role/"
  assume_role_policy = data.aws_iam_policy_document.ct_config_aggregator_trust.json
}

resource "aws_iam_role_policy_attachment" "ct_config_aggregator_role_policy_attachment" {
  role       = aws_iam_role.ct_config_aggregator_role.name
  policy_arn = "arn:aws:iam::aws:policy/service-role/AWSConfigRoleForOrganizations"
}
