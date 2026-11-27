output "site_url" {
  value = "https://${var.domain}"
}

output "pages_hosts" {
  value = concat([var.domain], [for s in var.pages_subdomains : "${s}.${var.domain}"])
}

output "email_addresses" {
  value = [for a in var.email_aliases : "${a}@${var.domain}"]
}
