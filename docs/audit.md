# Reconcile the bill before sizing anything

Select the previous complete billing month in UTC. `baseline(client, start, end)` in [audit.py](../tools/audit.py) requests net amortized cost by linked account and service. It paginates, checks currency and combines results with decimal arithmetic. The command-line demo runs against local data. Run the SDK helper only with an authorized client. Cost Explorer calls can incur charges.

## Ownership and allocation

Activate allocation keys after they appear in Billing. Tag policies standardize values on supported resources. [The tag module](../modules/tags) rejects missing mandatory tags and reserved overrides. Use explicit propagation for managed instances, volumes and Karpenter nodes. Track unsupported charges, missing tags and deliberately shared spend separately. Backfill cannot recover a tag a resource never carried.

[The billing root](../examples/billing) sets monthly account budgets. Reuse an existing anomaly monitor by ARN or create one service monitor. Supply an approved encrypted bucket to enable the Athena-compatible Cost and Usage Report. After configuring the catalog, adapt the [query](../examples/billing/baseline.sql). It shows unblended costs. Reconcile discounts, credits, commitments and shared costs before comparing with net amortized totals.

Create a filtered [billing view](../modules/billing-view) for selected linked accounts and share it through RAM with a member. Restrict reporting access to the view ARN. Verify finance cannot read another group’s view. Tag-only filters omit untagged spend. Compare against the full account baseline. See [AWS billing views](https://docs.aws.amazon.com/cost-management/latest/userguide/billing-view.html).

## Decision process

1. Join the inventory with owners, environments and IaC state. Collect 30 days of CloudWatch usage, peaks and Compute Optimizer recommendations.
2. Replace synthetic costs with effective rates and priced candidates. Verify disjoint populations. Include telemetry, endpoint and failover costs.
3. Review [the report](../reports/audit.md) with owners. Start with one reversible dev change. Compare availability, latency and effective spend over similar periods.
4. Record the approved change, expected savings, realized savings and rollback owner. Keep real exports inside company systems.
