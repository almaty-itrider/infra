# GitHub Pages apex addresses:
# https://docs.github.com/en/pages/configuring-a-custom-domain-for-your-github-pages-site/managing-a-custom-domain-for-your-github-pages-site
locals {
  github_pages_ipv4 = [
    "185.199.108.153",
    "185.199.109.153",
    "185.199.110.153",
    "185.199.111.153",
  ]
  github_pages_ipv6 = [
    "2606:50c0:8000::153",
    "2606:50c0:8001::153",
    "2606:50c0:8002::153",
    "2606:50c0:8003::153",
  ]
}

# Not proxied: GitHub must see real DNS to issue the Let's Encrypt certificate.
resource "cloudflare_dns_record" "apex_a" {
  for_each = toset(local.github_pages_ipv4)

  zone_id = var.zone_id
  name    = var.domain
  type    = "A"
  content = each.value
  ttl     = 1
  proxied = false
  comment = "GitHub Pages (managed by Terraform)"
}

resource "cloudflare_dns_record" "apex_aaaa" {
  for_each = toset(local.github_pages_ipv6)

  zone_id = var.zone_id
  name    = var.domain
  type    = "AAAA"
  content = each.value
  ttl     = 1
  proxied = false
  comment = "GitHub Pages (managed by Terraform)"
}

resource "cloudflare_dns_record" "pages_subdomain" {
  for_each = toset(var.pages_subdomains)

  zone_id = var.zone_id
  name    = "${each.value}.${var.domain}"
  type    = "CNAME"
  content = "${var.github_user}.github.io"
  ttl     = 1
  proxied = false
  comment = "GitHub Pages (managed by Terraform)"
}

# Domain verification: prevents other GitHub users from claiming the domain.
resource "cloudflare_dns_record" "github_pages_challenge" {
  count = var.github_pages_challenge == "" ? 0 : 1

  zone_id = var.zone_id
  name    = "_github-pages-challenge-${var.github_user}.${var.domain}"
  type    = "TXT"
  content = "\"${var.github_pages_challenge}\""
  ttl     = 1
  comment = "GitHub Pages domain verification (managed by Terraform)"
}

# Start with p=none (monitor only). Tighten to quarantine/reject once
# outgoing mail for the domain is set up and reports look clean.
resource "cloudflare_dns_record" "dmarc" {
  zone_id = var.zone_id
  name    = "_dmarc.${var.domain}"
  type    = "TXT"
  content = "\"v=DMARC1; p=none; rua=mailto:${var.email_aliases[0]}@${var.domain}\""
  ttl     = 1
  comment = "DMARC (managed by Terraform)"
}
