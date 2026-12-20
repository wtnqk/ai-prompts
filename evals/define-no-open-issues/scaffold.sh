#!/bin/sh
set -eu
cat > orders.py <<'EOT'
def total(order):
    return sum(price * count for price, count in order["lines"])

def place(order):
    return {"id": order["id"], "total": total(order)}
EOT
