# Operating a multi-account organization

## Inventory before ownership

Use an approved read-only role and short-lived session. The paginated `discover(client)` helper in [inventory.py](../tools/inventory.py) only calls ListAccounts. Reconcile IDs, OU ancestry, owners and status with [accounts.yaml](../config/accounts.yaml). Keep real exports private. Compare inventory with Terraform state and GitOps. Missing state warrants investigation.

In [inventory mode](../examples/inventory), Terraform reads the existing organization. Member creation, OU management and policy attachment default off. To adopt OUs, enable management in a private copy and import the appropriate IDs into their matching addresses before planning. One such address is `module.accounts.aws_organizations_organizational_unit.top["Security"]`. Preserve stable keys. Review every parent change.

For [a new organization](../examples/new-organization), use a standalone management account and unique private email addresses. Confirm quotas and trusted service access. Enable an organization instance of Identity Center in its home Region before delegating access administration. Keep applications in members.

## Grant access by task

- Federate through an identity provider with MFA. Synchronize groups through SCIM and resolve group IDs privately. The users and groups YAML describe directory ownership. User provisioning stays in the identity provider.
- Edit [assignments](../config/identity-center/assignments.yaml). Choose full account names, direct OU membership or `all_member_accounts`. Include both NonProd and Prod to cover all workloads. Selectors form a union. Management is excluded even for auditors.
- Run `python tools/inventory.py` and review the diff against [the matrix](../reports/access.md). Reconcile after account creation, moves and removals. Review [the assignment plan](../examples/assignments) from the delegated member. The management account retains its dedicated access administration.
- Permission sets grant discovery. Kubernetes write access also needs namespace-scoped access. A one-hour session limits duration. A contractor’s end date must revoke group membership separately.
- [Cross-account IAM](../modules/iam) trusts a named role and restricts actions and resources. Authorize the source role to assume the target. The optional legacy IAM user gets no password or access key. Use [OIDC](../modules/github-oidc) for pipelines with one exact subject per environment.
- Maintain two recovery custodians, root MFA and a controlled management session. Verify recovery before federation changes. Log elevations, revoke them promptly and review CloudTrail after use.

## Pilot service ceilings

[The SCP module](../modules/scps) renders documents with no attachments by default. Workloads and Sandbox use Deny with NotAction to exempt approved services. Keep the existing Allow chain. Removing a denial still requires an IAM grant. Separate denials protect Regions, AMIs, logging, keys, EBS encryption and metadata settings.

```hcl
module "pilot" {
  source  = "../../modules/scps"
  targets = { Sandbox = "ou-ab12-abcdefgh" }
  attach  = false
}
```

1. Enable all organization features, SCPs and tag policies. Save current documents and attachments. Account for inherited restrictions, global endpoints and dependent services.
2. Verify approved AMI owners, role dependencies, CloudTrail maintenance and tag requirements. Ensure public access blocks are already enabled. Limit access to the security automation exception.
3. Start in a dedicated pilot OU. Verify administrator recovery, deployment, necessary reads and intended denials. A child cannot override an inherited deny. Management principals and service-linked roles are outside SCP coverage.
4. Roll out in batches. If a required action fails, restore the previous attachment or detach just the pilot from the independent management session. Keep evidence and the policy type enabled.
5. Reserve unconditional denial for **Suspended** after dependency and billing review. Check ongoing charges. An SCP does not terminate running resources.

[AWS SCP evaluation](https://docs.aws.amazon.com/organizations/latest/userguide/orgs_manage_policies_scps_evaluation.html) · [Identity Center delegation](https://docs.aws.amazon.com/singlesignon/latest/userguide/delegated-admin.html)

## Protect state

Use versioned, encrypted S3 state with separate access boundaries for organization, identity, policies and billing. Use native locking. Restrict object deletion to lock files. Workload roles should receive only specific exported values. Organization changes remain outside the application release workflow.
