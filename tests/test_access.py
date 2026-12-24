"""Check account assignments, guardrails and budget references."""

import subprocess
import sys
from pathlib import Path

from tools.inventory import access, config


def test_access():
    """Verify the effective assignments and the published access table."""
    rows = access()
    assert sum(1 for g, p, n in rows if g == "security-auditors") == 12
    assert all(n != "company-mgmt-billing" for g, p, n in rows)
    assert not any(p == "developer" and n.endswith("-prod") for g, p, n in rows)
    assert not any(g == "analytics-engineers" and "platform" in n for g, p, n in rows)
    assert all(
        a.startswith(("budgets:", "ce:"))
        for a in config("identity-center/permission-sets")["billing-readonly"][
            "actions"
        ]
    )
    assert subprocess.check_output(
        [sys.executable, "tools/inventory.py"], text=True
    ) == Path("reports/access.md").read_text(encoding="utf-8")


def test_guardrails():
    """Check quarantine settings and the scope of deny policies."""
    policy = config("policies/scps")
    assert policy["quarantine"] == "Suspended"
    for rules in policy["guardrails"].values():
        assert (
            isinstance(rules["enabled"], bool)
            and rules["statement"]["Effect"] == "Deny"
        )
    assert (
        "iam:CreateAccessKey"
        in policy["guardrails"]["BlockLongTermKeys"]["statement"]["Action"]
    )
    assert all("*" not in x for x in policy["targets"].values())


def test_budgets_reference_accounts():
    """Match each positive budget to its account ID."""
    members = config("accounts")
    for name, b in config("billing/budgets").items():
        assert b["account"] == members[name]["id"] and b["usd"] > 0
