# Cloudflare Email Routing: receive mail at <alias>@4etam.com and forward it
# to a real inbox.
#
# Done once by hand in the dashboard (Email -> Email Routing):
#   1. Enable Email Routing for the zone. Cloudflare adds the MX, SPF and
#      DKIM records itself.
#   2. Add var.forward_to as a destination address and click the link in the
#      verification email Cloudflare sends.
#
# Terraform manages only the forwarding rules.
resource "cloudflare_email_routing_rule" "alias" {
  for_each = toset(var.email_aliases)

  zone_id = var.zone_id
  name    = "Forward ${each.value}@${var.domain}"
  enabled = true

  matchers = [{
    type  = "literal"
    field = "to"
    value = "${each.value}@${var.domain}"
  }]

  actions = [{
    type  = "forward"
    value = [var.forward_to]
  }]
}
