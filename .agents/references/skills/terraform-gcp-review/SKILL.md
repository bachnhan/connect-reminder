---
name: terraform-gcp-review
description: >-
  Reviews Terraform and Google Cloud configuration for style, safety, and GCP
  alignment. Use when reviewing .tf files, infra/, Terraform PRs, GCP IAM,
  Cloud Run, load balancers, Cloud Armor, or when the user asks for a Terraform
  or GCP infrastructure review.
---

# Terraform + GCP review

Apply this checklist when reviewing Terraform (`*.tf`) or GCP-related infra. Prefer **actionable** findings (severity + fix). Run **`terraform fmt -check`**, **`terraform validate`**, and **`tflint`** (with [google plugin](https://github.com/terraform-linters/tflint-ruleset-google) if available) when the repo supports it.

## 1. Style & structure (Google + HashiCorp)

- **Layout** — Group resources by purpose (`network.tf`, `lb.tf`); avoid one file per resource unless tiny modules.
- **Naming** — Resource **labels** in HCL: `snake_case` (e.g. `web_server`). GCP **resource `name` arguments** follow API rules (often kebab-case). Don’t repeat the resource type in the HCL name (`google_compute_global_address.main` not `main_global_address`). Singular names; use `main` when there is only one of that type.
- **Variables** — Every variable: **`type`** + **`description`**. No default for environment-specific values (`project_id`, `region` for prod). Defaults OK for stable tuning (e.g. rate limits). Booleans: **positive** names (`enable_x`). Numeric names include **units** (`ram_size_gb`, `rate_limit_interval_sec`).
- **Outputs** — Every output has **`description`**. Values must come from **resource attributes**, not passthrough of input vars (preserves dependency graph).
- **Locals** — Use for repeated expressions; avoid unnecessary indirection.
- **Formatting** — `terraform fmt`; HashiCorp [style guide](https://developer.hashicorp.com/terraform/language/style): meta-args first, args, then nested blocks; align `=` in groups.
- **Scripts** — Prefer Terraform resources over external scripts; scripts that create infra belong outside state only with strong justification and import/migration plan.

Refs: [Google — general style](https://cloud.google.com/docs/terraform/best-practices/general-style-structure), [HashiCorp — style](https://developer.hashicorp.com/terraform/language/style).

## 2. Modules & providers

- **Root vs child** — Child modules do not configure **`backend`** or default **`provider`** blocks** (callers own these). Pin **`required_providers`** / **`required_version`**.
- **Modules** — Clear inputs/outputs; version published modules with **SemVer** constraints (`~>`). See [Google — reusable modules](https://cloud.google.com/docs/terraform/best-practices/reusable-modules).
- **APIs** — Enable services with `google_project_service`; set **`disable_on_destroy = false`** unless you intend to tear APIs down with the stack.

## 3. State, secrets, and CI

- **Remote state** — Backend encrypted, least-privilege access; no credentials in repo.
- **Sensitive** — Mark sensitive outputs `sensitive = true`; never commit `terraform.tfstate` or `*.auto.tfvars` with secrets.
- **Plan in CI** — Require `terraform plan` (and optionally policy checks) on PRs for infra changes.

## 4. GCP security & IAM

- **Bindings** — Prefer **`google_project_iam_member`** (or resource-specific `_iam_member`) for additive grants; avoid **`_binding`** unless you intentionally **authoritatively** replace all members on a role.
- **Principle of least privilege** — Service accounts: minimal roles; custom roles where needed.
- **Workload Identity** — Prefer WIF for GitHub/GitLab → GCP over long-lived keys.
- **Public exposure** — Flag **`allUsers`** / **`allAuthenticatedUsers`** on buckets, Cloud Run `invoker`, or firewall rules unless explicitly required and documented.
- **Data** — `deletion_protection`, `lifecycle { prevent_destroy }` for stateful resources (DBs, etc.) where appropriate.

## 5. Networking & load balancing (common in serverless + GCLB)

- **Schemes** — Match **`load_balancing_scheme`** (`EXTERNAL_MANAGED` for modern external HTTPS + serverless NEGs) to [documented pairs](https://cloud.google.com/load-balancing/docs/load-balancing-overview).
- **Serverless NEGs** — Region aligns with Cloud Run/Functions; backend service is **global** for external HTTPS + serverless.
- **URL maps** — Host rules and path matchers match how clients call the app (paths, host headers); default backend behavior explicit.
- **Certificates** — Managed certs: domains match **DNS**; document **PROVISIONING → ACTIVE** wait.
- **Cloud Armor** — Policy attachment on backend service; rate limits and default allow rule priorities reviewed for lockout risk.
- **Ingress** — Cloud Run **`internal-and-cloud-load-balancing`** (current `gcloud` name) vs public; call out breakage if traffic bypasses LB.

## 6. Cloud Run / Cloud Functions (Gen2)

- **Image / revision** — Pin digests or controlled tags where reproducibility matters.
- **Env / secrets** — Secrets from Secret Manager, not plain env in tfvars.
- **Scaling & CPU** — Min/max instances and CPU allocation appropriate to cost and cold start.
- **Labels** — Consistent **`labels`** for cost allocation and operations.

## 7. Review output format

For each finding: **Severity** (blocker / major / minor / nit), **location** (file + resource), **issue**, **suggestion**. End with: **Pre-merge**: `fmt`, `validate`, `plan` (and `tflint` if configured).

## 8. Repo-specific touchpoints (navinome)

- Logger LB + Armor: `infra/logger-lb/`, `infra/logger-armor/`, `docs/deploy.md` §6d, `functions/scripts/*logger*`.
- After ingress lock: URLs must hit **LB**; Terraform URL map should align with **`NEXT_PUBLIC_LOGGER_COLLECT_URL`** / tracker path conventions.
