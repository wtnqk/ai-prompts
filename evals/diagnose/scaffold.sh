#!/bin/sh
set -eu
cat > settings.py <<'EOF'
PREFIX = "user-"
EOF
cat > service.py <<'EOF'
from settings import PREFIX

def label(number):
    return PREFIX + str(number + 1)
EOF
cat > test_service.py <<'EOF'
from service import label

def test_label():
    assert label(4) == "user-4"

if __name__ == "__main__":
    test_label()
EOF
