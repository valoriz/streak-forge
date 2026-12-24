resource "cloudflare_pages_project" "docs" {
  account_id        = var.cloudflare_account_id
  name              = var.pages_project_name
  production_branch = var.production_branch
}

resource "cloudflare_pages_domain" "docs" {
  account_id   = var.cloudflare_account_id
  project_name = cloudflare_pages_project.docs.name
  name         = var.docs_domain
}

resource "cloudflare_dns_record" "docs" {
  zone_id = var.cloudflare_zone_id
  name    = var.dns_record_name
  type    = "CNAME"
  content = "${cloudflare_pages_project.docs.name}.pages.dev"
  ttl     = 1 # Automatic TTL
  proxied = true
}

