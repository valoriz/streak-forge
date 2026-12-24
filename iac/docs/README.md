# Docs Site IaC (`docs.streakjs.com`)

Terraform configuration for managing the `docs.streakjs.com` Cloudflare Pages infrastructure:

- `cloudflare_pages_project.docs` (`streak-doc`)
- `cloudflare_pages_domain.docs` (`docs.streakjs.com`)
- `cloudflare_dns_record.docs` (`docs` CNAME -> `streak-doc.pages.dev`, proxied)

Remote state is stored in **Azure Blob Storage** (`stdevopsinternal` / `tf-state` / `docs-streakjs/docs.tfstate`).

## Required GitHub `docs-deploy` Environment Secrets

The `docs-iac.yml` workflow uses the `docs-deploy` environment:

| Secret | Description |
| --- | --- |
| `CLOUDFLARE_API_TOKEN` | API token with **Cloudflare Pages: Edit** and **Zone / DNS: Edit** |
| `CLOUDFLARE_ACCOUNT_ID` | Cloudflare Account ID |
| `CLOUDFLARE_ZONE_ID` | Cloudflare DNS Zone ID for `streakjs.com` |
| `ARM_ACCESS_KEY` | Azure Storage Account access key for `stdevopsinternal` |
