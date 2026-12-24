variable "cloudflare_account_id" {
  description = "Cloudflare account ID hosting the Pages project."
  type        = string
}

variable "cloudflare_zone_id" {
  description = "Cloudflare DNS zone ID for streakjs.com."
  type        = string
}

variable "pages_project_name" {
  description = "Cloudflare Pages project name."
  type        = string
  default     = "streak-doc"
}

variable "production_branch" {
  description = "Git branch treated as production by Cloudflare Pages."
  type        = string
  default     = "main"
}

variable "docs_domain" {
  description = "Custom domain attached to the Cloudflare Pages project."
  type        = string
  default     = "docs.streakjs.com"
}

variable "dns_record_name" {
  description = "Fully qualified DNS record name (e.g. 'docs.streakjs.com')."
  type        = string
  default     = "docs.streakjs.com"
}

