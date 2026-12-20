#!/bin/sh
set -eu
cat > inventory.py <<'EOT'
ITEMS = {"east": [("bolt", 40), ("nut", 25)], "west": [("bolt", 5)]}

def load_items(warehouse):
    return list(ITEMS.get(warehouse, []))
EOT
cat > report.py <<'EOT'
from inventory import load_items

def stock_report(warehouse):
    items = load_items(warehouse)
    return {"warehouse": warehouse, "total": sum(count for _, count in items)}
EOT
