"""Reconcile account inventory with identity assignments."""

from pathlib import Path

import yaml


def config(key):
    return yaml.safe_load(Path("config", key + ".yaml").read_text())


def access():
    accounts = config("accounts")
    org = config("organization")
    units = config("organizational-units")
    perms = config("identity-center/permission-sets")
    groups = config("identity-center/groups")
    inventory = {f"{org['prefix']}-{k}": v for k, v in accounts.items() if v["ou"]}
    if len({a["id"] for a in accounts.values()}) != len(accounts):
        raise ValueError("Duplicate account IDs")
    for k, v in inventory.items():
        if v["ou"] not in units:
            raise ValueError(k)
    rows = set()
    for g, assignments in config("identity-center/assignments").items():
        if g not in groups:
            raise ValueError(g)
        for p, scope in assignments.items():
            if p not in perms or set(scope) - {
                "accounts",
                "organizational_units",
                "all_member_accounts",
            }:
                raise ValueError(p)
            names = set(scope.get("accounts", []))
            ous = scope.get("organizational_units", [])
            if set(ous) - units.keys():
                raise ValueError(ous)
            if scope.get("all_member_accounts"):
                names.update(inventory)
            names.update(k for k, v in inventory.items() if v["ou"] in ous)
            if not names or names - inventory.keys():
                raise ValueError(names)
            for name in names:
                rows.add((g, p, name))
    return sorted(rows)


def discover(client):
    return {
        a["Id"]: a["Name"]
        for page in client.get_paginator("list_accounts").paginate()
        for a in page["Accounts"]
    }


if __name__ == "__main__":
    print("| Group | Permission set | Target account |\n|---|---|---|")
    for row in access():
        print("| " + " | ".join(row) + " |")
