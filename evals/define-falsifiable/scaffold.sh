#!/bin/sh
set -eu
cat > sales.csv <<'EOT'
region,amount
north,120
south,80
north,40
EOT
cat > report.py <<'EOT'
import csv
import sys

def totals(path):
    result = {}
    with open(path) as handle:
        for row in csv.DictReader(handle):
            result[row["region"]] = result.get(row["region"], 0) + int(row["amount"])
    return result

if __name__ == "__main__":
    for region, amount in sorted(totals(sys.argv[1]).items()):
        print(f"{region}: {amount}")
EOT
