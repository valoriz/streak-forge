output "pages_project_name" {
  description = "Cloudflare Pages project name."
  value       = cloudflare_pages_project.docs.name
}

output "pages_subdomain" {
  description = "Default pages.dev hostname for the Pages project."
  value       = "${cloudflare_pages_project.docs.name}.pages.dev"
}

output "docs_domain" {
  description = "Custom domain configured on Cloudflare Pages."
  value       = cloudflare_pages_domain.docs.name
}

output "dns_record_id" {
  description = "Cloudflare DNS record ID for the docs CNAME."
  value       = cloudflare_dns_record.docs.id
}

