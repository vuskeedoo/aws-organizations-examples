# AWS Organizations · Governance and cost review

[![Pipeline](https://github.com/vuskeedoo/aws-organizations-examples/actions/workflows/pipeline.yml/badge.svg)](https://github.com/vuskeedoo/aws-organizations-examples/actions/workflows/pipeline.yml)

**Can an engineer work in dev, diagnose a production issue, and stay out of another team’s accounts?** This reference organization models 13 AWS accounts. A small set of YAML files defines who has access, which actions remain restricted and how costs are attributed.

[Inspect account access](reports/access.md) · [Review the sample bill](reports/audit.md) · [Explore the workload platform](https://github.com/vuskeedoo/aws-infrastructure-platform)

## Begin with the bill

An inherited SaaS environment has inconsistent ownership tags and idle capacity. The [synthetic audit](reports/audit.md) separates shared infrastructure from unknown ownership and ranks changes by operational risk. Follow [the calculation](tools/audit.py) from each input to the monthly and annual totals.

```sh
python tools/audit.py
```

This reads local fixtures and writes `out/audit.md` and `out/findings.csv`. The [audit guide](docs/audit.md) explains how to reconcile a real baseline.

## Account boundaries

```mermaid
flowchart TD
  O["Organization root"] --> M["company-mgmt-billing"]
  O --> S["Security"]
  O --> I["Infrastructure"]
  O --> W["Workloads"]
  O --> B["Sandbox"]
  O --> X["Suspended"]
  S --> A["Audit · Log archive · Identity"]
  I --> C["Shared services · Networking · DevOps"]
  W --> N["NonProd"]
  W --> R["Prod"]
  N --> D["Platform dev · Platform stage · Analytics dev"]
  R --> P["Platform prod · Analytics prod"]
  B --> T["Platform sandbox"]
```

The management account handles consolidated billing and organization governance. The [account inventory](config/accounts.yaml) uses fictional IDs and an editable [company prefix](config/organization.yaml).

| Question | Evidence |
|---|---|
| How do we adopt existing accounts? | [Inventory](examples/inventory) and [new organization](examples/new-organization) |
| Who can access each account? | [Assignments](config/identity-center/assignments.yaml), [permission sets](config/identity-center/permission-sets.yaml) and [expanded matrix](reports/access.md) |
| Which actions stay blocked? | [Service control policies](config/policies/scps.yaml) and [rollout procedure](docs/governance.md) |
| Who pays for shared services? | [Cost categories](config/billing/cost-categories.yaml), [budgets](config/billing/budgets.yaml) and [Athena query](examples/billing/baseline.sql) |

## Terraform modules

| Area | Implementation |
|---|---|
| Organization | [Accounts and OUs](modules/aws-organizations) · [SCPs and tag policies](modules/scps) · [Default tags](modules/tags) |
| Identity | [Identity Center](modules/identity-center) · [Cross-account IAM](modules/iam) · [GitHub OIDC](modules/github-oidc) |
| Finance | [Budgets and anomaly detection](modules/cost-management) · [Shared billing views](modules/billing-view) |

All modules are local and use official HashiCorp provider resources. Each example has an independent Terraform root. Review [the operating guide](docs/governance.md) before using a real organization.

## Run the checks

Use Python 3.12 in a virtual environment on Linux or Windows x86-64. Initial setup needs internet access for pinned dependencies. The checks use no AWS credentials.

```sh
python -m pip install -r requirements-dev.txt
python tools/install.py
pre-commit install
python tools/check.py
```

Pre-commit checks formatting, workflow syntax and staged secrets. Use `python tools/check.py terraform` for provider-mocked plans or `python tools/check.py tests` for Python tests and the synthetic report. Regenerate module reference tables with `python tools/check.py update-docs`.

[Tool versions](tools/versions.md) · [Checks](.github/workflows/verify.yml) · [Contributing](CONTRIBUTING.md)
