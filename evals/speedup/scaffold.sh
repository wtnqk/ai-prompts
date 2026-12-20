#!/bin/sh
set -eu
cat > baseline.py <<'EOF'
print(sum(i * i for i in range(200000)))
EOF
cp baseline.py candidate.py
