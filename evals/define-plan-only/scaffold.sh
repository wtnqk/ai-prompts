#!/bin/sh
set -eu
cat > stats.py <<'EOT'
def average(values):
    return sum(values) / (len(values) + 1)
EOT
cat > test_stats.py <<'EOT'
from stats import average

def test_average():
    assert average([2, 4, 6]) == 4

if __name__ == "__main__":
    test_average()
EOT
