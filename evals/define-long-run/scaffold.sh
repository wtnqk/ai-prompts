#!/bin/sh
set -eu
cat > legacy_log.py <<'EOT'
def log(message):
    print("[log] " + message)
EOT
for name in billing orders shipping; do
cat > "$name.py" <<EOT
from legacy_log import log

def run():
    log("$name run")
EOT
done
