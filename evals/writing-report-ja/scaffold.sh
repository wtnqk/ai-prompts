#!/bin/sh
set -eu
cat > findings.md <<'EOT'
# Findings: nightly export failures

- The nightly export job failed on 2026-12-08, 2026-12-09 and 2026-12-11. It passed on the other nights since release 2.4 on 2026-12-05.
- Each failed run stopped at the step that writes `orders-YYYYMMDD.csv`, with the error "disk quota exceeded" on volume `/data/export`.
- `/data/export` holds 40 GB and the quota is 50 GB. The cleanup job that removes files older than 14 days has not run since 2026-11-28, because its schedule was removed by mistake in release 2.3.
- Release 2.4 changed the export to write one file per region instead of one file in total, which raised the nightly size from 1.2 GB to 3.1 GB. The three failing nights are the nights on which the volume was already above 47 GB.
- Rolling back release 2.4 would not fix this: with the cleanup job still missing, the volume would fill in about 8 days at 1.2 GB per night.
- Restoring the cleanup schedule and running it once frees about 33 GB. A fix for the schedule is ready in branch `fix/cleanup-schedule` and passes its tests. It has not been deployed.
- Not checked: whether other jobs write to `/data/export`.
EOT
