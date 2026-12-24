locals {
  config = jsondecode(file("${path.module}/config.json"))
}

resource "cloudflare_pages_project" "docs" {
  account_id        = var.cloudflare_account_id
  name              = local.config.pages_project_name
  production_branch = local.config.production_branch
}

resource "cloudflare_pages_domain" "docs" {
  account_id   = var.cloudflare_account_id
  project_name = cloudflare_pages_project.docs.name
  name         = local.config.docs_domain
}

resource "cloudflare_dns_record" "docs" {
  zone_id = local.config.cloudflare_zone_id
  name    = local.config.dns_record.name
  type    = local.config.dns_record.type
  content = "${cloudflare_pages_project.docs.name}.pages.dev"
  ttl     = local.config.dns_record.ttl
  proxied = local.config.dns_record.proxied
}
