variable "domain" {
  description = "Apex domain managed in this Cloudflare zone."
  type        = string
  default     = "4etam.com"
}

variable "zone_id" {
  description = "Cloudflare Zone ID of the domain (Overview page, right sidebar)."
  type        = string
}

variable "account_id" {
  description = "Cloudflare Account ID (Overview page, right sidebar)."
  type        = string
}

variable "github_user" {
  description = "GitHub username that owns the Pages sites."
  type        = string
}

variable "github_pages_challenge" {
  description = "Value of the _github-pages-challenge TXT record from GitHub profile Settings -> Pages. Leave empty until GitHub shows it."
  type        = string
  default     = ""
}

variable "pages_subdomains" {
  description = "Subdomains served by GitHub Pages. Add \"docs\" only once a repo with that custom domain exists."
  type        = list(string)
  default     = ["www"]
}

variable "forward_to" {
  description = "Real inbox that receives mail sent to the domain aliases."
  type        = string
}

variable "email_aliases" {
  description = "Local parts forwarded to forward_to, e.g. [\"me\"] -> me@4etam.com."
  type        = list(string)
  default     = ["me"]
}
