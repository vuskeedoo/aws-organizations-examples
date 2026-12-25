# AWS Organizations

Modeled an AWS organization with [13 sample accounts](config/accounts.yaml) for security, shared infrastructure, and application workloads.

**Tools** · Terraform · AWS IAM Identity Center · AWS Budgets · Python

## Project Highlights

- Defined [team permissions](reports/access.md) so platform engineers can inspect production without changing it.
- Wrote [service control policies](config/policies/scps.yaml) to prevent users from stopping CloudTrail logging or creating IAM access keys.
- Set [monthly budgets](config/billing/budgets.yaml) for development, staging, and production under one consolidated bill.

## AWS Cost Auditing

The [sample audit](reports/audit.md) groups simulated AWS charges by account and service. It flags resources with missing team tags and tracks shared network costs separately.

## Resources

[Governance guide](docs/governance.md) · [Terraform modules](modules) · [Billing guide](docs/audit.md) · [AWS Infrastructure Platform](https://github.com/vuskeedoo/aws-infrastructure-platform)

<details>
<summary>Run local checks</summary>

On Linux or Windows x86-64, activate a Python 3.12 virtual environment outside the repository. The checks use mock providers and require no AWS credentials.

```sh
python -m pip install -r requirements-dev.txt -r quality/requirements.txt
python tools/install.py
pre-commit install
pre-commit run --all-files --hook-stage manual
python tools/check.py
```

The [source checks](.github/workflows/pre-commit.yml) run alongside the verification matrix in CI and before releases. The manual command runs the same checks and may reformat files. Review the diff before staging. Commits also run the fast checks and staged Gitleaks scan.

To update the rules, import the [ci-lint export](https://github.com/vuskeedoo/cicd-pipelines/tree/f5c515d00d96e450556d45447ac31b72c67f6b2d#reuse-in-another-repository) as a unit.

[Tool versions](tools/versions.md) · [CI checks](.github/workflows/verify.yml) · [Contributing](CONTRIBUTING.md)

</details>
