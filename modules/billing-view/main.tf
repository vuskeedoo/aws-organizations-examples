resource "aws_billing_view" "subset" {
  name         = var.name
  source_views = [var.source_arn]

  data_filter_expression {
    dimensions {
      key    = "LINKED_ACCOUNT"
      values = var.accounts
    }
  }

  tags = var.tags

  lifecycle {
    precondition {
      condition = (
        length(var.accounts) > 0 &&
        alltrue([for a in concat(var.accounts, [var.recipient]) : can(regex("^[0-9]{12}$", a))])
      )
      error_message = "Explicit linked accounts and recipient are required."
    }
  }
}

resource "aws_ram_resource_share" "internal" {
  name                      = var.name
  allow_external_principals = false
  tags                      = var.tags
}

resource "aws_ram_resource_association" "view" {
  resource_arn       = aws_billing_view.subset.arn
  resource_share_arn = aws_ram_resource_share.internal.arn
}

resource "aws_ram_principal_association" "team" {
  principal          = var.recipient
  resource_share_arn = aws_ram_resource_share.internal.arn
}
