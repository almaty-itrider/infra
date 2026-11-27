# infra

[![Terraform](https://github.com/almaty-itrider/infra/actions/workflows/terraform.yml/badge.svg)](https://github.com/almaty-itrider/infra/actions/workflows/terraform.yml)

Infrastructure as code for **4etam.com**, managed with Terraform on Cloudflare.

| File        | Manages                                                         |
|-------------|-----------------------------------------------------------------|
| `dns.tf`    | Apex A/AAAA and `www` CNAME for GitHub Pages, Pages domain verification, DMARC |
| `email.tf`  | Cloudflare Email Routing: `me@4etam.com` → personal inbox       |

## Usage

```bash
cp terraform.tfvars.example terraform.tfvars   # fill in IDs and addresses
export CLOUDFLARE_API_TOKEN=...                 # scoped to the 4etam.com zone
terraform init
terraform plan
terraform apply
```

The API token needs: `Zone → DNS → Edit`, `Zone → Email Routing Rules → Edit`,
`Account → Email Routing Addresses → Edit`.

After the first apply, confirm the destination address from the email Cloudflare sends.

## CI

Every push and pull request runs `terraform fmt -check` and `terraform validate`.
`apply` is run locally for now.

## Roadmap

- [ ] Remote state in Cloudflare R2 (S3 backend)
- [ ] `terraform plan` on pull requests with the plan posted as a comment
- [ ] Redirect for 4etam.kz
