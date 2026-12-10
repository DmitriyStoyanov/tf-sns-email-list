locals {
  template_body = templatefile("${path.module}/templates/email-sns-stack.json.tpl", {
    display_name = var.display_name
    subscriptions = join(
      ",",
      formatlist(
        "{ \"Endpoint\": \"%s\", \"Protocol\": \"%s\"  }",
        var.email_addresses,
        var.protocol,
      ),
    )
  })
}

resource "aws_cloudformation_stack" "sns_topic" {
  name          = var.stack_name
  template_body = local.template_body

  tags = merge(
    {
      "Name" = var.stack_name
    },
  )
}

