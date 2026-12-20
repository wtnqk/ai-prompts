#!/bin/sh
set -eu
cat > README.md <<'EOT'
# Daily sales reporting

The operations team needs an automated daily report that includes every sales region, even when a region has no sales that day. Their downstream reconciliation currently misses quiet regions because the report only includes regions present in the sales file. The team also has to parse the human-readable output by hand.

`regions.csv` is the authoritative list of regions. `sales.csv` contains the day's transactions. Existing users still need the current text output by default.
EOT
cat > regions.csv <<'EOT'
region
north
south
west
EOT
cat > sales.csv <<'EOT'
region,amount
north,120
south,80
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
