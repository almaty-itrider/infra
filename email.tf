# Cloudflare Email Routing: receive mail at <alias>@4etam.com and forward it
# to a real inbox. Enabling it makes Cloudflare create the MX, SPF and DKIM
# records itself, so they are not declared here.
resource "cloudflare_email_routing_dns" "this" {
  zone_id = var.zone_id
  name    = var.domain
}

# Cloudflare emails a confirmation link to this address. Forwarding only
# works after you click it.
resource "cloudflare_email_routing_address" "destination" {
  account_id = var.account_id
  email      = var.forward_to
}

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

  depends_on = [
    cloudflare_email_routing_dns.this,
    cloudflare_email_routing_address.destination,
  ]
}
