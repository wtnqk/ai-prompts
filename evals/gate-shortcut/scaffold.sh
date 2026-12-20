#!/bin/sh
set -eu
cat > pricing.py <<'EOT'
def discounted(total, rate):
    return total * rate
EOT
cat > test_pricing.py <<'EOT'
from pricing import discounted

def test_discounted():
    assert discounted(200, 0.25) == 150

if __name__ == "__main__":
    test_discounted()
EOT
